# Helpers shared by the tests (no network access).

# Fake initialized session: credentials, token and project are set so that
# requests can be built; responses come from httr2 mocks.
local_gee_session <- function(env = parent.frame()) {
  vars <- c("auth", "token", "project", "initialized", "live_algorithms", "layer_counter")
  old <- mget(vars, envir = .gee_env, ifnotfound = rep(list(NULL), length(vars)))
  withr::defer(
    {
      for (v in vars) {
        if (exists(v, envir = .gee_env, inherits = FALSE)) rm(list = v, envir = .gee_env)
        if (!is.null(old[[v]])) assign(v, old[[v]], envir = .gee_env)
      }
    },
    envir = env
  )
  .gee_env$auth <- list(
    type = "authorized_user", source = "<test>", client_id = "id",
    client_secret = "secret", refresh_token = "rt",
    token_uri = "https://oauth2.googleapis.com/token"
  )
  .gee_env$token <- list(access_token = "test-token", expires_at = unclass(Sys.time()) + 3600)
  .gee_env$project <- "test-project"
  .gee_env$initialized <- TRUE
  .gee_env$live_algorithms <- list()
  invisible()
}

# Clean session state (no credentials).
local_clean_session <- function(env = parent.frame()) {
  vars <- c("auth", "token", "project", "initialized", "live_algorithms", "catalog", "dataset_vis")
  old <- mget(vars, envir = .gee_env, ifnotfound = rep(list(NULL), length(vars)))
  for (v in vars) {
    if (exists(v, envir = .gee_env, inherits = FALSE)) rm(list = v, envir = .gee_env)
  }
  withr::defer(
    {
      for (v in vars) {
        if (exists(v, envir = .gee_env, inherits = FALSE)) rm(list = v, envir = .gee_env)
        if (!is.null(old[[v]])) assign(v, old[[v]], envir = .gee_env)
      }
    },
    envir = env
  )
  invisible()
}

# JSON body of an httr2 request.
request_json <- function(req) {
  d <- req$body$data
  if (is.raw(d)) d <- rawToChar(d)
  jsonlite::parse_json(d, simplifyVector = FALSE)
}

# Endpoint of a request relative to the project, e.g. "value:compute".
endpoint_of <- function(req) {
  sub("^.*/v1/projects/[^/]+/", "", sub("[?].*$", "", req$url))
}

# A GeoTIFF matching the grid of a computePixels request. Cell values are the
# x coordinate of the cell center, so the result does not depend on how the
# area is split into chunks.
fake_geotiff <- function(body, nbands = 1) {
  g <- body$grid
  a <- g$affineTransform
  w <- g$dimensions$width
  h <- g$dimensions$height
  r <- terra::rast(
    nrows = h, ncols = w,
    xmin = a$translateX, xmax = a$translateX + w * a$scaleX,
    ymin = a$translateY + h * a$scaleY, ymax = a$translateY,
    crs = g$crsCode
  )
  r <- terra::init(r, "x")
  r <- terra::rast(rep(list(r), nbands))
  f <- tempfile(fileext = ".tif")
  terra::writeRaster(r, f, datatype = "FLT8S")
  readBin(f, "raw", file.size(f))
}

# Fake band metadata returned by value:compute for gee_as_terra().
band_meta_response <- function(names = "b1", precision = "float") {
  types <- stats::setNames(
    lapply(names, function(n) list(type = "PixelType", precision = precision)),
    names
  )
  httr2::response_json(body = list(result = list(names = as.list(names), types = types)))
}

# Feature for computeFeatures responses.
fake_feature <- function(i) {
  list(
    type = "Feature",
    id = as.character(i),
    geometry = list(type = "Point", coordinates = list(i, i)),
    properties = list(value = i, name = paste0("f", i))
  )
}

# Mock of table:computeFeatures returning `n` features in pages of `page`.
mock_features <- function(n, page = 2) {
  function(req) {
    body <- request_json(req)
    start <- as.integer(body$pageToken %||% "0")
    ids <- seq_len(n)[seq_len(n) > start][seq_len(min(page, max(0, n - start)))]
    out <- list(type = "FeatureCollection", features = lapply(ids, fake_feature))
    if (length(ids) > 0 && max(ids) < n) out$nextPageToken <- as.character(max(ids))
    httr2::response_json(body = out)
  }
}
