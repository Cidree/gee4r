describe("gee_initialize()", {
  it("resolves the project and checks the connection", {
    local_clean_session()
    withr::local_envvar(EARTHENGINE_PROJECT = "env-project", GOOGLE_CLOUD_PROJECT = "")
    withr::local_options(gee4r.project = NULL)
    set_credentials(c(
      parse_credentials(list(type = "authorized_user", client_id = "c", client_secret = "s", refresh_token = "r"), "<test>"),
      list(token = list(access_token = "t", expires_at = unclass(Sys.time()) + 3600))
    ))
    httr2::local_mocked_responses(function(req) {
      expect_equal(endpoint_of(req), "value:compute")
      httr2::response_json(body = list(result = 1))
    })
    expect_message(gee_initialize(), "env-project")
    expect_true(gee_is_initialized())
    expect_equal(gee_project(), "env-project")
    expect_message(gee_initialize(project = "arg-project"), "arg-project")
    withr::local_options(gee4r.project = "option-project")
    gee_initialize(quiet = TRUE)
    expect_equal(gee_project(), "option-project")
  })

  it("errors without project or when the check fails", {
    local_clean_session()
    withr::local_envvar(EARTHENGINE_PROJECT = "", GOOGLE_CLOUD_PROJECT = "")
    withr::local_options(gee4r.project = NULL)
    set_credentials(c(
      parse_credentials(list(type = "authorized_user", client_id = "c", client_secret = "s", refresh_token = "r"), "<test>"),
      list(token = list(access_token = "t", expires_at = unclass(Sys.time()) + 3600))
    ))
    expect_error(gee_initialize(), "No Google Cloud project")
    httr2::local_mocked_responses(function(req) {
      httr2::response_json(
        status_code = 403,
        body = list(error = list(code = 403, message = "Earth Engine API has not been used in project", status = "PERMISSION_DENIED"))
      )
    })
    expect_error(gee_initialize(project = "p"), "Could not connect")
    expect_false(gee_is_initialized())
    expect_error(gee_project(), "Not connected")
  })
})

describe("gee_session()", {
  it("describes the session", {
    local_gee_session()
    msgs <- character()
    out <- withCallingHandlers(gee_session(), message = function(m) {
      msgs <<- c(msgs, conditionMessage(m))
      invokeRestart("muffleMessage")
    })
    expect_match(paste(msgs, collapse = ""), "test-project")
    expect_true(out$initialized)
    expect_equal(out$credentials$type, "authorized_user")
  })
})
