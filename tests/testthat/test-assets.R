# Asset management: requests as in the Python client (`ee.data.listAssets()`,
# `copyAsset()`, ...), answered by a small fake asset store.

root <- "projects/test-project/assets"

# Fake projects.assets API over `assets`, a named list name -> type. Records
# the requests in `store$requests`.
local_asset_store <- function(assets = list(), policy = list(etag = "E1"), env = parent.frame()) {
  store <- new.env()
  store$assets <- assets
  store$properties <- list()
  store$policy <- policy
  store$requests <- list()
  path_of <- function(req) sub("[?].*$", "", sub("^https://[^/]+/v1/", "", req$url))
  query_of <- function(req) httr2::url_parse(req$url)$query
  children <- function(parent) {
    nms <- names(store$assets)
    nms[dirname(nms) == parent]
  }
  not_found <- function() {
    httr2::response_json(status_code = 404, body = list(error = list(message = "Asset not found.", status = "NOT_FOUND")))
  }
  httr2::local_mocked_responses(function(req) {
    store$requests <- c(store$requests, list(req))
    path <- path_of(req)
    method <- req$method %||% if (is.null(req$body)) "GET" else "POST"
    q <- query_of(req)
    if (grepl(":listAssets$", path)) {
      parent <- sub(":listAssets$", "", path)
      if (!grepl("/assets", parent)) parent <- paste0(parent, "/assets")
      kids <- children(parent)
      # Two pages when there are more than 2 children.
      page <- if (is.null(q$pageToken)) head(kids, 2) else tail(kids, -2)
      body <- list(assets = lapply(page, function(n) list(type = store$assets[[n]], name = n, id = n, updateTime = "2026-12-01T10:00:00Z")))
      if (is.null(q$pageToken) && length(kids) > 2) body$nextPageToken <- "next"
      return(httr2::response_json(body = body))
    }
    if (grepl(":getIamPolicy$", path)) return(httr2::response_json(body = store$policy))
    if (grepl(":setIamPolicy$", path)) {
      store$policy <- request_json(req)$policy
      return(httr2::response_json(body = store$policy))
    }
    if (grepl(":(copy|move)$", path)) {
      from <- sub(":(copy|move)$", "", path)
      to <- request_json(req)$destinationName
      store$assets[[to]] <- store$assets[[from]]
      if (grepl(":move$", path)) store$assets[[from]] <- NULL
      return(httr2::response_json(body = list(name = to)))
    }
    if (method == "POST" && grepl("/assets$", path)) {
      name <- paste0(path, "/", q$assetId)
      store$assets[[name]] <- request_json(req)$type
      return(httr2::response_json(body = list(name = name)))
    }
    if (method == "DELETE") {
      if (is.null(store$assets[[path]])) return(not_found())
      store$assets[[path]] <- NULL
      return(httr2::response_json(body = list()))
    }
    if (method == "PATCH") return(httr2::response_json(body = list(name = path)))
    if (path == root) {
      return(httr2::response_json(body = list(type = "FOLDER", name = root, quota = list(
        sizeBytes = "1000", maxSizeBytes = "10000", assetCount = "5", maxAssets = "50000"
      ))))
    }
    if (is.null(store$assets[[path]])) return(not_found())
    httr2::response_json(body = list(type = store$assets[[path]], name = path, sizeBytes = "123", properties = list(a = 1)))
  }, env = env)
  store
}

last_req <- function(store) store$requests[[length(store$requests)]]
req_paths <- function(store, method = NULL) {
  reqs <- store$requests
  if (!is.null(method)) reqs <- Filter(function(r) identical(r$method, method), reqs)
  vapply(reqs, function(r) sub("[?].*$", "", sub("^https://[^/]+/v1/", "", r$url)), "")
}

a <- function(x) paste0(root, "/", x)

describe("asset ids", {
  it("are converted to asset names", {
    local_gee_session()
    expect_equal(asset_name("folder/img"), a("folder/img"))
    expect_equal(asset_name(a("x")), a("x"))
    expect_equal(asset_name(root), root)
    expect_equal(asset_name(paste0(root, "/")), root)
    expect_equal(asset_name("users/me/x"), "projects/earthengine-legacy/assets/users/me/x")
  })
})

describe("gee_asset_list()", {
  it("lists the project root and follows page tokens", {
    local_gee_session()
    store <- local_asset_store(list(
      "projects/test-project/assets/f" = "FOLDER",
      "projects/test-project/assets/img" = "IMAGE",
      "projects/test-project/assets/tab" = "TABLE"
    ))
    out <- gee_asset_list()
    expect_equal(out$id, a(c("f", "img", "tab")))
    expect_equal(out$type, c("Folder", "Image", "Table"))
    expect_s3_class(out$updated, "POSIXct")
    expect_true(all(is.na(out$size_bytes)))
    # Root folders are listed with projects/p:listAssets.
    expect_equal(unique(req_paths(store)), "projects/test-project:listAssets")
    expect_length(store$requests, 2)
  })

  it("descends folders, filters types and fetches sizes", {
    local_gee_session()
    store <- local_asset_store(list(
      "projects/test-project/assets/f" = "FOLDER",
      "projects/test-project/assets/f/g" = "FOLDER",
      "projects/test-project/assets/f/g/img" = "IMAGE",
      "projects/test-project/assets/f/coll" = "IMAGE_COLLECTION",
      "projects/test-project/assets/f/coll/i1" = "IMAGE"
    ))
    expect_equal(gee_asset_list("f")$id, a(c("f/g", "f/coll")))
    expect_equal(gee_asset_list("f", recursive = TRUE)$id, a(c("f/g", "f/coll", "f/g/img")))
    out <- gee_asset_list("f", recursive = TRUE, type = c("image", "ImageCollection"), size = TRUE)
    expect_equal(out$id, a(c("f/coll", "f/g/img", "f/coll/i1")))
    expect_equal(out$size_bytes, c(123, 123, 123))
    expect_equal(nrow(gee_asset_list("f", recursive = TRUE, n = 1)), 1)
  })

  it("sends the filter", {
    local_gee_session()
    store <- local_asset_store(list("projects/test-project/assets/c" = "IMAGE_COLLECTION"))
    gee_asset_list("c", filter = "properties.cloud < 10")
    expect_equal(httr2::url_parse(last_req(store)$url)$query$filter, "properties.cloud < 10")
    expect_match(last_req(store)$url, "assets/c:listAssets", fixed = TRUE)
  })

  it("validates its arguments", {
    local_gee_session()
    expect_error(gee_asset_list(type = "Raster"), "Unknown asset type")
    expect_error(gee_asset_list(n = 0), "positive")
    expect_error(gee_asset_list(recursive = "yes"), "TRUE")
  })
})

describe("gee_asset_info() and gee_asset_exists()", {
  it("returns metadata and checks existence", {
    local_gee_session()
    store <- local_asset_store(list("projects/test-project/assets/img" = "IMAGE"))
    info <- gee_asset_info("img")
    expect_s3_class(info, "gee_info")
    expect_equal(info$type, "Image")
    expect_equal(info$sizeBytes, 123)
    expect_true(gee_asset_exists("img"))
    expect_false(gee_asset_exists("nope"))
    expect_error(gee_asset_info("nope"), "not found")
  })
})

describe("gee_asset_create_folder() and gee_asset_create_collection()", {
  it("create assets as the Python client", {
    local_gee_session()
    store <- local_asset_store()
    expect_equal(gee_asset_create_folder("f"), a("f"))
    req <- last_req(store)
    expect_equal(req_paths(store), "projects/test-project/assets")
    expect_equal(httr2::url_parse(req$url)$query$assetId, "f")
    expect_equal(request_json(req), list(type = "FOLDER"))

    gee_asset_create_collection("f/c", properties = list(source = "S2"))
    expect_equal(request_json(last_req(store)), list(type = "IMAGE_COLLECTION", properties = list(source = "S2")))
  })

  it("create missing parents", {
    local_gee_session()
    store <- local_asset_store(list("projects/test-project/assets/a" = "FOLDER"))
    gee_asset_create_folder("a/b/c", parents = TRUE)
    expect_setequal(names(store$assets), a(c("a", "a/b", "a/b/c")))
    expect_error(gee_asset_create_folder(root), "Cannot create")
    expect_error(gee_asset_create_collection("x", properties = list(1)), "named list")
  })
})

describe("gee_asset_delete()", {
  it("deletes assets, and folders recursively", {
    local_gee_session()
    withr::local_options(gee4r.quiet = TRUE)
    store <- local_asset_store(list(
      "projects/test-project/assets/img" = "IMAGE",
      "projects/test-project/assets/f" = "FOLDER",
      "projects/test-project/assets/f/c" = "IMAGE_COLLECTION",
      "projects/test-project/assets/f/c/i" = "IMAGE",
      "projects/test-project/assets/f/t" = "TABLE"
    ))
    gee_asset_delete("img")
    expect_equal(req_paths(store, "DELETE"), a("img"))
    expect_error(gee_asset_delete("f"), "not empty")
    deleted <- gee_asset_delete("f", recursive = TRUE)
    # Deepest first, the folder last.
    expect_equal(deleted, a(c("f/c/i", "f/c", "f/t", "f")))
    expect_length(store$assets, 0)
    expect_error(gee_asset_delete(root), "root folder")
  })
})

describe("gee_asset_copy() and gee_asset_move()", {
  it("copy and move single assets", {
    local_gee_session()
    withr::local_options(gee4r.quiet = TRUE)
    store <- local_asset_store(list("projects/test-project/assets/img" = "IMAGE"))
    gee_asset_copy("img", "img2", overwrite = TRUE)
    req <- last_req(store)
    expect_match(req$url, "assets/img:copy$")
    expect_equal(request_json(req), list(destinationName = a("img2"), overwrite = TRUE))
    gee_asset_move("img2", "img3")
    req <- last_req(store)
    expect_match(req$url, "assets/img2:move$")
    expect_equal(request_json(req), list(destinationName = a("img3")))
    expect_setequal(names(store$assets), a(c("img", "img3")))
  })

  it("copy and move folders recursively", {
    local_gee_session()
    withr::local_options(gee4r.quiet = TRUE)
    store <- local_asset_store(list(
      "projects/test-project/assets/f" = "FOLDER",
      "projects/test-project/assets/f/c" = "IMAGE_COLLECTION",
      "projects/test-project/assets/f/c/i" = "IMAGE",
      "projects/test-project/assets/f/t" = "TABLE"
    ))
    expect_error(gee_asset_copy("f", "g"), "recursive = TRUE")
    gee_asset_copy("f", "g", recursive = TRUE)
    expect_true(all(a(c("g", "g/c", "g/c/i", "g/t")) %in% names(store$assets)))
    expect_equal(store$assets[[a("g/c")]], "IMAGE_COLLECTION")
    gee_asset_move("g", "h", recursive = TRUE)
    expect_false(any(startsWith(names(store$assets), a("g"))))
    expect_true(all(a(c("h", "h/c", "h/c/i", "h/t")) %in% names(store$assets)))
    expect_error(gee_asset_move(root, "x"), "root folder")
  })
})

describe("gee_asset_set_properties()", {
  it("names each property in the update mask, as the Python client", {
    local_gee_session()
    store <- local_asset_store(list("projects/test-project/assets/img" = "IMAGE"))
    gee_asset_set_properties("img", list(sensor = "S2", version = 2, old = NULL))
    req <- last_req(store)
    expect_equal(req$method, "PATCH")
    expect_match(req$url, "assets/img$")
    expect_equal(request_json(req), list(
      updateMask = list(paths = list('properties."sensor"', 'properties."version"', 'properties."old"')),
      asset = list(properties = list(sensor = "S2", version = 2, old = NULL))
    ))
  })

  it("sets start and end times", {
    local_gee_session()
    store <- local_asset_store(list("projects/test-project/assets/img" = "IMAGE"))
    gee_asset_set_properties("img", start_time = "2024-06-01", end_time = as.Date("2024-09-01"))
    expect_equal(request_json(last_req(store)), list(
      updateMask = list(paths = list("start_time", "end_time")),
      asset = list(startTime = "2024-06-01T00:00:00Z", endTime = "2024-09-01T00:00:00Z")
    ))
    expect_error(gee_asset_set_properties("img"), "Nothing to update")
    expect_error(gee_asset_set_properties("img", list(1)), "named list")
    expect_error(gee_asset_set_properties("img", start_time = "soon"), "date")
  })
})

describe("gee_asset_acl() and gee_asset_set_acl()", {
  policy <- list(etag = "E1", bindings = list(
    list(role = "roles/owner", members = list("user:me@x.com")),
    list(role = "roles/viewer", members = list("user:a@x.com", "allUsers"))
  ))

  it("reads the IAM policy as an ACL", {
    local_gee_session()
    store <- local_asset_store(list("projects/test-project/assets/img" = "IMAGE"), policy = policy)
    acl <- gee_asset_acl("img")
    expect_equal(acl, list(owners = "user:me@x.com", writers = character(0), readers = "user:a@x.com", all_users_can_read = TRUE))
    expect_match(last_req(store)$url, "assets/img:getIamPolicy$")
    expect_equal(request_json(last_req(store)), setNames(list(), character(0)))
  })

  it("keeps owners and the fields not given", {
    local_gee_session()
    store <- local_asset_store(list("projects/test-project/assets/img" = "IMAGE"), policy = policy)
    acl <- gee_asset_set_acl("img", writers = "b@x.com", all_users_can_read = FALSE)
    expect_equal(request_json(last_req(store)), list(policy = list(
      bindings = list(
        list(role = "roles/owner", members = list("user:me@x.com")),
        list(role = "roles/viewer", members = list("user:a@x.com")),
        list(role = "roles/editor", members = list("user:b@x.com"))
      ),
      etag = "E1"
    )))
    expect_equal(acl$writers, "user:b@x.com")
    expect_false(acl$all_users_can_read)
    expect_error(gee_asset_set_acl("img"), "Nothing to change")
    expect_error(gee_asset_set_acl("img", readers = 1), "character")
  })

  it("keeps bindings of other roles", {
    local_gee_session()
    custom <- list(role = "roles/custom", members = list("user:c@x.com"))
    p2 <- policy
    p2$bindings <- c(p2$bindings, list(custom))
    store <- local_asset_store(list("projects/test-project/assets/img" = "IMAGE"), policy = p2)
    gee_asset_set_acl("img", readers = character(0))
    sent <- request_json(last_req(store))$policy$bindings
    expect_true(any(vapply(sent, identical, logical(1), custom)))
    viewers <- Filter(function(b) identical(b$role, "roles/viewer"), sent)
    expect_equal(viewers[[1]]$members, list("allUsers"))
  })
})

describe("gee_asset_quota()", {
  it("returns usage and limits of the project root", {
    local_gee_session()
    store <- local_asset_store()
    q <- gee_asset_quota()
    expect_equal(q$quota, c("asset_count", "size_bytes"))
    expect_equal(q$usage, c(5, 1000))
    expect_equal(q$limit, c(50000, 10000))
    expect_equal(q$used, c(5 / 50000, 0.1))
  })

  it("rejects folders that are not roots", {
    local_gee_session()
    store <- local_asset_store(list("projects/test-project/assets/f" = "FOLDER"))
    expect_error(gee_asset_quota("f"), "not a root folder")
  })
})
