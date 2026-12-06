# Isolate credential discovery from the real user files.
local_no_credentials <- function(env = parent.frame()) {
  home <- withr::local_tempdir(.local_envir = env)
  withr::local_envvar(
    HOME = home,
    USERPROFILE = home,
    APPDATA = home,
    GEE4R_CREDENTIALS = "",
    GOOGLE_APPLICATION_CREDENTIALS = "",
    CLOUDSDK_CONFIG = file.path(home, "gcloud"),
    R_USER_CONFIG_DIR = file.path(home, "rconfig"),
    .local_envir = env
  )
  home
}

write_json_file <- function(x, path) {
  dir.create(dirname(path), recursive = TRUE, showWarnings = FALSE)
  writeLines(jsonlite::toJSON(x, auto_unbox = TRUE), path)
  path
}

authorized_user <- list(
  type = "authorized_user", client_id = "cid", client_secret = "csec",
  refresh_token = "rtok", quota_project_id = "quota-project"
)

describe("credential_candidates()", {
  it("looks in the user folder as Python and gcloud do", {
    home <- withr::local_tempdir()
    profile <- withr::local_tempdir()
    appdata <- withr::local_tempdir()
    withr::local_envvar(HOME = home, USERPROFILE = profile, APPDATA = appdata, CLOUDSDK_CONFIG = "")
    unix <- credential_candidates(os = "unix")
    expect_equal(unname(unix["earthengine"]), file.path(home, ".config", "earthengine", "credentials"))
    expect_equal(unname(unix["gcloud"]), file.path(home, ".config", "gcloud", "application_default_credentials.json"))
    win <- credential_candidates(os = "windows")
    expect_equal(unname(win["earthengine"]), file.path(profile, ".config", "earthengine", "credentials"))
    expect_equal(unname(win["gcloud"]), file.path(appdata, "gcloud", "application_default_credentials.json"))
  })
})

describe("parse_credentials()", {
  it("parses authorized_user and service_account files", {
    creds <- parse_credentials(authorized_user, "x")
    expect_equal(creds$type, "authorized_user")
    expect_equal(creds$project, "quota-project")
    sa <- parse_credentials(list(
      type = "service_account", client_email = "sa@p.iam.gserviceaccount.com",
      private_key = "KEY", project_id = "p"
    ), "y")
    expect_equal(sa$type, "service_account")
    expect_equal(sa$token_uri, "https://oauth2.googleapis.com/token")
    expect_equal(sa$project, "p")
  })

  it("reads Earth Engine Python credentials with their own client", {
    creds <- parse_credentials(list(
      refresh_token = "r", client_id = "c", client_secret = "s",
      project = "ee-project", scopes = list("a", "b")
    ), "z")
    expect_equal(creds$project, "ee-project")
    expect_equal(creds$scopes, c("a", "b"))
  })

  it("explains unusable credentials", {
    expect_match(parse_credentials(list(refresh_token = "r"), "z")$problem, "localhost")
    expect_match(parse_credentials(list(type = "external_account"), "z")$problem, "unsupported")
    expect_match(parse_credentials(list(type = "service_account"), "z")$problem, "client_email")
    expect_match(parse_credentials(list(type = "authorized_user"), "z")$problem, "refresh_token")
    expect_match(
      parse_credentials(c(authorized_user, token_uri = "http://evil.example/token"), "z")$problem,
      "https"
    )
  })
})

describe("find_credentials()", {
  it("searches the candidates in order", {
    home <- local_no_credentials()
    ee_file <- write_json_file(list(refresh_token = "r"), file.path(home, ".config", "earthengine", "credentials"))
    gcloud <- write_json_file(authorized_user, file.path(home, "gcloud", "application_default_credentials.json"))
    creds <- find_credentials()
    expect_equal(creds$source, gcloud)

    sa_file <- write_json_file(
      list(type = "service_account", client_email = "a@b", private_key = "K"),
      file.path(home, "sa.json")
    )
    withr::local_envvar(GOOGLE_APPLICATION_CREDENTIALS = sa_file)
    expect_equal(find_credentials()$type, "service_account")

    own <- write_json_file(authorized_user, file.path(home, "own.json"))
    withr::local_envvar(GEE4R_CREDENTIALS = own)
    expect_equal(find_credentials()$source, own)
  })

  it("uses explicit credentials", {
    local_no_credentials()
    expect_equal(find_credentials(authorized_user)$source, "<list>")
    expect_error(find_credentials("does-not-exist.json"), "does not exist")
    expect_error(find_credentials(list(type = "external_account")), "Cannot use")
  })

  it("errors with guidance when nothing is found", {
    home <- local_no_credentials()
    write_json_file(list(refresh_token = "r"), file.path(home, ".config", "earthengine", "credentials"))
    expect_error(find_credentials(), "gcloud auth application-default login")
    expect_error(find_credentials(), "localhost")
  })
})

describe("gee_auth() and gee_deauth()", {
  it("sets and clears the session credentials", {
    local_clean_session()
    local_no_credentials()
    expect_message(out <- gee_auth(credentials = authorized_user), "authorized_user")
    expect_equal(out$type, "authorized_user")
    expect_equal(.gee_env$auth$refresh_token, "rtok")
    gee_deauth()
    expect_null(.gee_env$auth)
  })

  it("deletes the credentials cache on request", {
    local_clean_session()
    home <- local_no_credentials()
    write_json_file(authorized_user, cache_path())
    expect_true(file.exists(cache_path()))
    gee_deauth(clear_cache = TRUE)
    expect_false(file.exists(cache_path()))
  })

  it("validates the browser client file", {
    local_clean_session()
    home <- local_no_credentials()
    expect_error(gee_auth(client = "nope.json"), "does not exist")
    bad <- write_json_file(list(installed = list(client_id = "x")), file.path(home, "c.json"))
    expect_error(gee_auth(client = bad), "not an OAuth client")
  })

  it("logs in with the browser and caches the credentials", {
    local_clean_session()
    home <- local_no_credentials()
    client <- write_json_file(
      list(installed = list(client_id = "cid", client_secret = "csec", project_id = "proj")),
      file.path(home, "client.json")
    )
    local_mocked_bindings(
      oauth_flow_auth_code = function(...) {
        list(access_token = "at", refresh_token = "rt", expires_at = unclass(Sys.time()) + 3600)
      },
      .package = "httr2"
    )
    gee_auth(client = client, quiet = TRUE)
    expect_true(file.exists(cache_path()))
    cached <- jsonlite::read_json(cache_path())
    expect_equal(cached$refresh_token, "rt")
    expect_equal(cached$project, "proj")
    expect_equal(.gee_env$token$access_token, "at")
    expect_equal(.gee_env$auth$source, cache_path())
    skip_on_os("windows")
    expect_equal(format(file.mode(cache_path())), "600")
  })

  it("rejects OAuth clients with a non-https token_uri", {
    local_clean_session()
    home <- local_no_credentials()
    client <- write_json_file(
      list(installed = list(client_id = "cid", client_secret = "csec", token_uri = "http://evil.example/token")),
      file.path(home, "client.json")
    )
    expect_error(gee_auth(client = client, quiet = TRUE), "https")
  })
})

describe("gee_token()", {
  it("refreshes authorized_user tokens and caches them", {
    local_clean_session()
    set_credentials(parse_credentials(authorized_user, "x"))
    calls <- 0
    httr2::local_mocked_responses(function(req) {
      calls <<- calls + 1
      expect_match(req$url, "oauth2.googleapis.com/token")
      expect_equal(req$body$data$grant_type, I("refresh_token"))
      httr2::response_json(body = list(access_token = "fresh", expires_in = 3600))
    })
    expect_equal(gee_token(), "fresh")
    expect_equal(gee_token(), "fresh")
    expect_equal(calls, 1)
  })

  it("signs JWTs for service accounts", {
    local_clean_session()
    key <- openssl::rsa_keygen(2048)
    creds <- parse_credentials(list(
      type = "service_account", client_email = "sa@p.iam.gserviceaccount.com",
      private_key = openssl::write_pem(key)
    ), "sa")
    creds$scopes <- gee_scopes()
    jwt <- service_account_jwt(creds, now = 1000)
    parts <- strsplit(jwt, ".", fixed = TRUE)[[1]]
    expect_length(parts, 3)
    decode <- function(s) {
      s <- chartr("-_", "+/", s)
      s <- paste0(s, strrep("=", (4 - nchar(s) %% 4) %% 4))
      openssl::base64_decode(s)
    }
    claim <- jsonlite::parse_json(rawToChar(decode(parts[2])))
    expect_equal(claim$iss, "sa@p.iam.gserviceaccount.com")
    expect_equal(claim$exp, 4600)
    expect_match(claim$scope, "earthengine")
    expect_true(openssl::signature_verify(
      charToRaw(paste(parts[1:2], collapse = ".")),
      decode(parts[3]),
      hash = openssl::sha256,
      pubkey = key$pubkey
    ))

    set_credentials(creds)
    httr2::local_mocked_responses(function(req) {
      httr2::response_json(body = list(access_token = "sa-token", expires_in = 3600))
    })
    expect_equal(gee_token(), "sa-token")
  })

  it("errors without credentials or when refresh fails", {
    local_clean_session()
    expect_error(gee_token(), "Not authenticated")
    set_credentials(parse_credentials(authorized_user, "x"))
    httr2::local_mocked_responses(function(req) {
      httr2::response_json(status_code = 400, body = list(error = "invalid_grant", error_description = "Token has been expired or revoked."))
    })
    expect_error(gee_token(), "expired or revoked")
  })
})
