# -----------------------------------------------------------------------------
# Dataset catalog search
# -----------------------------------------------------------------------------

.gee_catalog_urls <- c(
  official = "https://raw.githubusercontent.com/samapriya/Earth-Engine-Datasets-List/master/gee_catalog.json",
  community = "https://raw.githubusercontent.com/samapriya/awesome-gee-community-datasets/master/community_datasets.json"
)

#' Search the Earth Engine dataset catalog
#'
#' Searches the Earth Engine public data catalog and, optionally, the
#' community catalog by keywords, like `geemap.search_ee_data()`. It does not
#' need [gee_initialize()].
#'
#' The catalogs are the lists maintained by Samapriya Roy
#' (<https://github.com/samapriya/Earth-Engine-Datasets-List> and
#' <https://github.com/samapriya/awesome-gee-community-datasets>), which
#' geemap also uses. They are updated regularly but are not maintained by
#' Google. They are downloaded once and cached for 7 days in
#' `tools::R_user_dir("gee4r", "cache")`.
#'
#' @param pattern Character vector of search terms, or `NULL` to return the
#'   whole catalog. A dataset matches when every term is found
#'   (case-insensitively) in its ID, title, tags or provider.
#' @param source Catalog to search: `"official"` (the Earth Engine data
#'   catalog), `"community"` (the awesome-gee-community-datasets catalog) or
#'   `"all"`.
#' @param type Character vector of dataset types to keep, such as `"image"`,
#'   `"image_collection"` or `"table"`. `NULL` keeps all of them.
#' @param regex Logical. Treat `pattern` as regular expressions instead of
#'   fixed strings?
#' @param refresh Logical. Download the catalog again even if it is cached?
#'
#' @returns A data frame with the columns `id`, `title`, `type`, `provider`,
#'   `start_date`, `end_date`, `tags`, `url` (documentation page) and
#'   `source`. Datasets whose ID or title match come first.
#' @family catalog
#' @export
#' @examplesIf interactive()
#' gee_search_datasets(c("sentinel-2", "level-2a"))
#' gee_search_datasets("elevation", type = "image")
#' gee_search_datasets("canopy height", source = "all")
gee_search_datasets <- function(pattern = NULL, source = c("official", "community", "all"),
                                type = NULL, regex = FALSE, refresh = FALSE) {
  assert_character(pattern, null_ok = TRUE)
  source <- rlang::arg_match(source)
  assert_character(type, null_ok = TRUE)
  assert_flag(regex)
  assert_flag(refresh)

  sources <- if (source == "all") names(.gee_catalog_urls) else source
  catalog <- do.call(rbind, lapply(sources, catalog_load, refresh = refresh))

  if (!is.null(type)) {
    catalog <- catalog[catalog$type %in% type, , drop = FALSE]
  }
  if (!is.null(pattern)) {
    primary <- paste(catalog$id, catalog$title, sep = " ")
    everything <- paste(primary, catalog$tags, catalog$provider, sep = " ")
    found <- function(text, term) grepl(term, text, ignore.case = TRUE, perl = TRUE)
    terms <- if (regex) pattern else vapply(pattern, regex_escape, character(1))
    keep <- Reduce(`&`, lapply(terms, found, text = everything))
    catalog <- catalog[keep, , drop = FALSE]
    primary <- primary[keep]
    in_primary <- Reduce(`+`, lapply(terms, found, text = primary))
    catalog <- catalog[order(-in_primary, catalog$id), , drop = FALSE]
  }
  rownames(catalog) <- NULL
  catalog
}

#' Recommended visualization of a dataset
#'
#' Returns the visualization parameters that Google recommends for an image or
#' image collection of the Earth Engine public data catalog, ready for the
#' `vis` argument of [gee_map()] and [gee_add_layer()]. It does not need
#' [gee_initialize()].
#'
#' The styles come from the catalog metadata published by Google
#' (<https://storage.googleapis.com/earthengine-stac/catalog/catalog.json>).
#' They apply to the original bands and values of the dataset, so they may not
#' suit computed images.
#'
#' Datasets with classes, such as `"ESA/WorldCover/v200"`, return `classes`: a
#' data frame with the value, color and label of each class. Long descriptions
#' are shortened to their first part. Datasets with more than 256 classes, or
#' without class colors, keep the style of the catalog.
#'
#' @param id Dataset ID, e.g. `"USGS/SRTMGL1_003"` (see
#'   [gee_search_datasets()]). Community datasets are not included.
#' @param style Name of the style, for datasets with several of them. By
#'   default, the first one, with a message that lists the others.
#'
#' @returns A named list of visualization parameters.
#' @family catalog
#' @export
#' @examplesIf interactive()
#' gee_dataset_vis("USGS/SRTMGL1_003")
#' gee_dataset_vis("ECMWF/ERA5/DAILY", style = "Daily mean surface pressure")
#'
#' # Classes, to draw the map and its legend
#' gee_dataset_vis("ESA/WorldCover/v200")$classes
#'
#' # Change some of the parameters
#' vis <- gee_dataset_vis("MODIS/061/MOD13Q1")
#' modifyList(vis, list(max = 9000))
gee_dataset_vis <- function(id, style = NULL) {
  assert_string(id)
  assert_string(style, null_ok = TRUE)
  styles <- .gee_env$dataset_vis[[id]]
  if (is.null(styles)) {
    styles <- dataset_styles(dataset_metadata(id), id)
    .gee_env$dataset_vis[[id]] <- styles
  }
  if (length(styles) == 0) {
    cli::cli_abort("The catalog has no image style for {.val {id}}.")
  }
  if (is.null(style)) {
    if (length(styles) > 1) {
      cli::cli_inform(c(
        "Using the style {.val {names(styles)[1]}}.",
        "i" = "Other styles: {.val {names(styles)[-1]}}."
      ))
    }
    return(styles[[1]])
  }
  if (!style %in% names(styles)) {
    cli::cli_abort(c(
      "{.val {id}} has no style {.val {style}}.",
      "i" = "Available styles: {.val {names(styles)}}."
    ))
  }
  styles[[style]]
}

#' Metadata (STAC) of a dataset in Google's catalog
#' @keywords internal
#' @noRd
dataset_metadata <- function(id, call = rlang::caller_env()) {
  # Datasets are grouped by the first part of the ID, or by project.
  parts <- strsplit(id, "/", fixed = TRUE)[[1]]
  folder <- if (parts[1] == "projects" && length(parts) > 1) parts[2] else parts[1]
  if (folder == "openet") folder <- "OpenET"
  url <- sprintf(
    "https://storage.googleapis.com/earthengine-stac/catalog/%s/%s.json",
    utils::URLencode(folder, reserved = TRUE),
    utils::URLencode(gsub("/", "_", id, fixed = TRUE), reserved = TRUE)
  )
  tryCatch(
    httr2::request(url) |>
      httr2::req_user_agent(gee_user_agent()) |>
      httr2::req_retry(max_tries = 3) |>
      httr2::req_perform() |>
      httr2::resp_body_json(check_type = FALSE),
    error = function(e) {
      if (inherits(e, "httr2_http_404")) {
        cli::cli_abort(c(
          "Dataset {.val {id}} not found in the Earth Engine catalog.",
          "i" = "Find dataset IDs with {.fn gee_search_datasets}."
        ), call = call)
      }
      cli::cli_abort("Could not download the metadata of {.val {id}}.", parent = e, call = call)
    }
  )
}

# CSS colors that R does not have, or has with another value.
.css_colors <- c(
  green = "#008000", purple = "#800080", maroon = "#800000", olive = "#808000", teal = "#008080"
)

#' Image styles in the metadata of a dataset, as named `vis` lists
#' @keywords internal
#' @noRd
dataset_styles <- function(meta, id) {
  styles <- list()
  for (s in meta$summaries[["gee:visualizations"]]) {
    image <- s$image_visualization
    if (is.null(image)) next
    v <- image$band_vis %||% image
    vis <- lapply(
      list(
        bands = v$bands %||% v$band_names, min = v$min, max = v$max,
        gain = v$gain, bias = v$bias, gamma = v$gamma, palette = v$palette
      ),
      unlist
    )
    vis <- vis[lengths(vis) > 0]
    if (!is.null(vis$min) || !is.null(vis$max)) {
      # Earth Engine takes a range or a gain, not both. The range is in raw
      # values, except in WorldClim 1, where it is already scaled.
      if (startsWith(id, "WORLDCLIM/V1/") && !is.null(vis$gain)) {
        vis$min <- vis$min / vis$gain
        vis$max <- vis$max / vis$gain
      }
      vis$gain <- vis$bias <- NULL
    }
    if (!is.null(vis$palette)) vis$palette <- css_colors(vis$palette)
    band <- Find(function(b) identical(b$name, vis$bands), meta$summaries[["eo:bands"]])
    classes <- dataset_classes(band[["gee:classes"]])
    if (!is.null(classes)) vis <- list(bands = vis$bands, classes = classes)
    styles[[s$display_name]] <- styles[[s$display_name]] %||% vis
  }
  styles
}

#' Classes of a band as a data frame, or `NULL` when they cannot be drawn
#' @keywords internal
#' @noRd
dataset_classes <- function(x) {
  # Some LANDFIRE datasets have thousands of classes: too many to send or read.
  if (length(x) == 0 || length(x) > 256) return(NULL)
  if (any(vapply(x, function(cl) is.null(cl$color), NA))) return(NULL)
  label <- vapply(x, function(cl) trimws(gsub("\\s+", " ", cl$description %||% cl$value)), "")
  # "Barren: at least 60% of area is ..." -> "Barren"
  short <- ifelse(nchar(label) > 60, sub("(: | - |[.] ).*$", "", label), label)
  data.frame(
    value = vapply(x, function(cl) as.numeric(cl$value), 0),
    color = css_colors(vapply(x, `[[`, "", "color")),
    label = if (anyDuplicated(short) > 0) label else short
  )
}

#' CSS color names to colors that R reads in the same way
#' @keywords internal
#' @noRd
css_colors <- function(x) {
  css <- x %in% names(.css_colors)
  x[css] <- .css_colors[x[css]]
  x
}

#' Load a dataset catalog from memory, the disk cache or the network
#'
#' @keywords internal
#' @noRd
catalog_load <- function(source, refresh = FALSE, max_age = 7 * 24 * 3600,
                         call = rlang::caller_env()) {
  cached <- .gee_env$catalog[[source]]
  if (!refresh && !is.null(cached)) return(cached)

  path <- file.path(tools::R_user_dir("gee4r", "cache"), paste0("catalog_", source, ".json"))
  fresh <- file.exists(path) &&
    difftime(Sys.time(), file.mtime(path), units = "secs") < max_age
  if (refresh || !fresh) {
    tryCatch(
      catalog_download(source, path),
      error = function(e) {
        if (!file.exists(path)) {
          cli::cli_abort("Could not download the {source} dataset catalog.", parent = e, call = call)
        }
        cli::cli_warn(
          c("Could not download the {source} dataset catalog; using the cached copy.", "x" = conditionMessage(e)),
          call = call
        )
      }
    )
  }
  catalog <- catalog_normalize(jsonlite::read_json(path), source)
  .gee_env$catalog[[source]] <- catalog
  catalog
}

#' @keywords internal
#' @noRd
catalog_download <- function(source, path) {
  resp <- httr2::request(.gee_catalog_urls[[source]]) |>
    httr2::req_user_agent(gee_user_agent()) |>
    httr2::req_retry(max_tries = 3) |>
    httr2::req_perform()
  dir.create(dirname(path), recursive = TRUE, showWarnings = FALSE)
  writeBin(httr2::resp_body_raw(resp), path)
  invisible(path)
}

#' Convert a catalog JSON list into a data frame with common columns
#'
#' @keywords internal
#' @noRd
catalog_normalize <- function(x, source) {
  field <- function(...) {
    vapply(x, function(d) {
      for (name in c(...)) {
        value <- d[[name]]
        if (!is.null(value) && length(value) == 1 && nzchar(value)) return(as.character(value))
      }
      NA_character_
    }, character(1))
  }
  data.frame(
    id = field("id"),
    title = field("title"),
    type = field("type"),
    provider = field("provider"),
    start_date = as.Date(field("start_date"), format = "%Y-%m-%d"),
    end_date = as.Date(field("end_date"), format = "%Y-%m-%d"),
    tags = field("tags"),
    url = field("asset_url", "docs"),
    source = rep(source, length(x)),
    stringsAsFactors = FALSE
  )
}

#' @keywords internal
#' @noRd
regex_escape <- function(x) {
  gsub("([][.|()^{}+$*?\\\\])", "\\\\\\1", x, perl = TRUE)
}
