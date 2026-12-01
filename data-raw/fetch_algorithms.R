# -----------------------------------------------------------------------------
# Refresh data-raw/algorithms.json from the live Earth Engine API
#
# Requires credentials (see ?gee_auth) and a project registered for Earth
# Engine. Run from the package root:
#
#   EARTHENGINE_PROJECT=my-project Rscript data-raw/fetch_algorithms.R
#
# Then regenerate the API with data-raw/generate_api.R and run
# devtools::document().
# -----------------------------------------------------------------------------

devtools::load_all(quiet = TRUE)
gee_initialize()
algs <- gee4r:::gee_fetch_algorithms()
jsonlite::write_json(algs, "data-raw/algorithms.json", auto_unbox = TRUE, pretty = TRUE, null = "null")
message("Saved ", length(algs$algorithms), " algorithms to data-raw/algorithms.json")
