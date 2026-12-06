describe("gee_request()", {
  it("builds authenticated project requests", {
    local_gee_session()
    req <- gee_request("value:compute", body = list(a = 1), query = list(fields = "name"))
    expect_equal(
      req$url,
      "https://earthengine.googleapis.com/v1/projects/test-project/value:compute?fields=name"
    )
    expect_equal(req$headers$`x-goog-user-project`, "test-project")
    expect_equal(request_json(req), list(a = 1))
    expect_match(req$options$useragent, "^gee4r/")
  })

  it("honours the base URL option", {
    local_gee_session()
    withr::local_options(gee4r.base_url = "https://earthengine-highvolume.googleapis.com")
    expect_match(gee_request("maps")$url, "^https://earthengine-highvolume")
  })

  it("refuses URL options that would send the token unencrypted", {
    local_gee_session()
    withr::local_options(gee4r.base_url = "http://example.com")
    expect_error(gee_request("maps"), "https URL")
    withr::local_options(gee4r.drive_url = "http://example.com/drive")
    expect_error(drive_request("files"), "https URL")
    withr::local_options(gee4r.base_url = "http://localhost:8080")
    expect_match(gee_request("maps")$url, "^http://localhost:8080/v1/")
  })

  it("surfaces Google error messages", {
    local_gee_session()
    httr2::local_mocked_responses(function(req) {
      httr2::response_json(
        status_code = 400,
        body = list(error = list(code = 400, message = "Image.load: Image asset 'X' not found.", status = "INVALID_ARGUMENT"))
      )
    })
    expect_error(gee_get_info(gee_image("X")), "asset 'X' not found")
  })

  it("adds hints for permission errors", {
    local_gee_session()
    httr2::local_mocked_responses(function(req) {
      httr2::response_json(
        status_code = 403,
        body = list(error = list(code = 403, message = "Permission denied.", status = "PERMISSION_DENIED"))
      )
    })
    expect_error(gee_get_info(gee_number(1)), "registered for Earth Engine")
  })
})
