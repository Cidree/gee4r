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
