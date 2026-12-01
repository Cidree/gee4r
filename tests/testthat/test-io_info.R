describe("gee_get_info()", {
  it("sends the expression and returns R values", {
    local_gee_session()
    httr2::local_mocked_responses(function(req) {
      body <- request_json(req)
      expect_equal(endpoint_of(req), "value:compute")
      expect_equal(body$expression$values[["0"]]$functionInvocationValue$functionName, "Number.add")
      httr2::response_json(body = list(result = list(bands = list("a", "b"), n = 3)))
    })
    out <- gee_get_info(gee_number(1)$add(2))
    expect_equal(out$bands, c("a", "b"))
    expect_equal(out$n, 3)
    raw <- gee_get_info(gee_number(1)$add(2), simplify = FALSE)
    expect_equal(raw$bands, list("a", "b"))
    expect_equal(gee_number(1)$add(2)$getInfo()$n, 3)
  })

  it("requires an initialized session", {
    local_clean_session()
    expect_error(gee_get_info(gee_number(1)), "gee_initialize")
  })
})
