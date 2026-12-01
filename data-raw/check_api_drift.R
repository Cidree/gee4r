# -----------------------------------------------------------------------------
# Compare the live Earth Engine algorithm list with the snapshot used to
# generate the R API (data-raw/algorithms.json).
#
#   EARTHENGINE_PROJECT=my-project Rscript data-raw/check_api_drift.R
#
# Reports added and removed algorithms, and algorithms whose signature
# (arguments, types, return type, deprecation) changed. If there are changes,
# run data-raw/fetch_algorithms.R and data-raw/generate_api.R.
# -----------------------------------------------------------------------------

devtools::load_all(quiet = TRUE)
gee_initialize(quiet = TRUE)

signature <- function(a) {
  args <- vapply(a$arguments %||% list(), function(g) {
    paste0(g$argumentName, ":", g$type, if (isTRUE(g$optional)) "?" else "")
  }, "")
  paste0(
    "(", paste(args, collapse = ", "), ") -> ", a$returnType %||% "",
    if (isTRUE(a$deprecated)) " [deprecated]" else "",
    if (isTRUE(a$hidden)) " [hidden]" else ""
  )
}
as_table <- function(x) {
  algs <- x$algorithms
  stats::setNames(vapply(algs, signature, ""), sub("^algorithms/", "", vapply(algs, `[[`, "", "name")))
}

live <- as_table(gee4r:::gee_fetch_algorithms())
snapshot <- as_table(jsonlite::read_json("data-raw/algorithms.json"))

added <- setdiff(names(live), names(snapshot))
removed <- setdiff(names(snapshot), names(live))
common <- intersect(names(live), names(snapshot))
changed <- common[live[common] != snapshot[common]]

cli::cli_h1("Earth Engine API drift")
cli::cli_text("Live: {length(live)} algorithms; snapshot: {length(snapshot)}.")
if (length(added)) cli::cli_bullets(stats::setNames(paste0(added, " ", live[added]), rep("+", length(added))))
if (length(removed)) cli::cli_bullets(stats::setNames(removed, rep("x", length(removed))))
for (n in changed) {
  cli::cli_bullets(c("!" = n, " " = paste("snapshot:", snapshot[[n]]), " " = paste("live:    ", live[[n]])))
}
if (!length(c(added, removed, changed))) cli::cli_alert_success("No changes.")
