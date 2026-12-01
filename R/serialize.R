# -----------------------------------------------------------------------------
# Serialization of expression graphs to the Earth Engine "Expression" format
#
# This is a port of `serializer.py` from the Earth Engine Python client
# (https://github.com/google/earthengine-api, Apache License 2.0), so that
# gee4r produces the same expressions:
#
# 1. Encoding: every value becomes a ValueNode stored in a scope under the
#    names "0", "1", ...; children are linked with `valueReference`, and
#    identical nodes are stored once (content hash).
# 2. Optimization: nodes used only once are inlined (up to a depth limit),
#    null/bool/number constants and argument references are always inlined,
#    arrays and dictionaries of constants collapse to a single constant, and
#    the remaining nodes are renumbered in visit order.
# -----------------------------------------------------------------------------

.gee_depth_limit <- 50

#' Serialize an Earth Engine object
#'
#' Converts the lazy expression graph of an Earth Engine object to the JSON
#' `Expression` that is sent to the REST API. Useful for debugging and for
#' comparing with the Python or JavaScript clients.
#'
#' @param x An Earth Engine object (or any value that can be encoded).
#' @param pretty Logical. Pretty-print the JSON?
#'
#' @returns A JSON string (class `json`).
#' @family low-level
#' @export
#' @examples
#' gee_image("USGS/SRTMGL1_003") |>
#'   gee_serialize(pretty = TRUE)
gee_serialize <- function(x, pretty = FALSE) {
  assert_flag(pretty)
  to_json(gee_encode(x), pretty = pretty)
}

#' Encode a value as an Expression (`list(result, values)`)
#'
#' @param unbound_name Name used for unnamed variables (only used internally
#'   to count nested functions while naming the arguments of user functions).
#' @keywords internal
#' @noRd
gee_encode <- function(x, unbound_name = NULL) {
  st <- new.env(parent = emptyenv())
  st$values <- list()
  st$index <- new.env(parent = emptyenv())
  st$unbound <- unbound_name
  result <- encode_cloud(x, st)
  optimize_expression(result, st$values)
}

# -- Pass 1: encoding ----------------------------------------------------------

#' Encode a value, store it in the scope and return its name
#' @keywords internal
#' @noRd
encode_cloud <- function(x, st) {
  node <- encode_cloud_node(x, st)
  key <- rlang::hash(node)
  name <- st$index[[key]]
  if (is.null(name)) {
    name <- as.character(length(st$values))
    st$values[[name]] <- node
    assign(key, name, envir = st$index)
  }
  name
}

#' Encode a value as a ValueNode whose children are value references
#' @keywords internal
#' @noRd
encode_cloud_node <- function(x, st) {
  if (is_gee(x)) {
    return(encode_gee_node(x, st))
  }
  if (is.null(x)) {
    return(list(constantValue = NULL))
  }
  if (inherits(x, c("Date", "POSIXt"))) {
    if (length(x) == 1 && !inherits(x, "AsIs")) {
      return(list(functionInvocationValue = list(
        functionName = "Date",
        arguments = list(value = list(constantValue = date_to_millis(x)))
      )))
    }
    x <- lapply(seq_along(x), function(i) x[i])
  }
  if (is.factor(x)) {
    x <- as.character(x)
  }
  if (is.raw(x)) {
    return(list(bytesValue = jsonlite::base64_enc(x)))
  }
  if (is.atomic(x)) {
    if (!is.logical(x) && !is.numeric(x) && !is.character(x)) {
      cli::cli_abort("Cannot encode an object of class {.cls {class(x)}}.", call = NULL)
    }
    if (length(x) == 1 && !inherits(x, "AsIs")) {
      return(list(constantValue = encode_scalar(x)))
    }
    x <- as.list(unclass(unname(x)))
  }
  if (is.list(x) && !is.data.frame(x) && !inherits(x, c("sf", "sfc", "sfg"))) {
    nms <- names(x)
    if (is.null(nms) || length(x) == 0) {
      values <- lapply(x, function(e) list(valueReference = encode_cloud(e, st)))
      if (!is.null(nms)) {
        return(list(dictionaryValue = list(values = empty_object())))
      }
      return(list(arrayValue = list(values = unname(values))))
    }
    if (anyNA(nms) || !all(nzchar(nms))) {
      cli::cli_abort("Lists must be either fully named (a dictionary) or unnamed (an array).", call = NULL)
    }
    keys <- sort_keys(nms)
    values <- lapply(keys, function(k) list(valueReference = encode_cloud(x[[k]], st)))
    return(list(dictionaryValue = list(values = named_list(values, keys))))
  }
  cli::cli_abort(
    c(
      "Cannot encode an object of class {.cls {class(x)}}.",
      "i" = "Convert it first, e.g. with {.fn gee_geometry} or {.fn gee_feature_collection}."
    ),
    call = NULL
  )
}

#' @keywords internal
#' @noRd
encode_scalar <- function(x) {
  if (is.na(x)) return(NULL)
  unclass(unname(x))
}

#' Milliseconds since the Unix epoch of a Date or POSIXct (UTC)
#' @keywords internal
#' @noRd
date_to_millis <- function(x) {
  if (inherits(x, "Date")) {
    return(as.numeric(x) * 86400000)
  }
  as.numeric(as.POSIXct(x)) * 1000
}

#' Encode a gee object according to its node
#' @keywords internal
#' @noRd
encode_gee_node <- function(x, st) {
  node <- x@node
  switch(node$kind,
    variable = {
      ref <- node$name %||% st$unbound
      if (is.null(ref)) {
        cli::cli_abort(
          "A mapped function's arguments cannot be used in client-side operations.",
          call = NULL
        )
      }
      list(argumentReference = ref)
    },
    constant = {
      value <- node$value
      # Lists and dictionaries are referenced, as `ee.List`/`ee.Dictionary` do.
      if (is.list(value) || (is.atomic(value) && (length(value) != 1 || inherits(value, "AsIs")))) {
        list(valueReference = encode_cloud(value, st))
      } else {
        encode_cloud_node(value, st)
      }
    },
    invocation = {
      invocation <- if (is.character(node$fn)) {
        list(functionName = node$fn)
      } else {
        list(functionReference = encode_cloud(node$fn, st))
      }
      args <- node$args
      args <- args[!vapply(args, is.null, logical(1))]
      keys <- sort_keys(names(args))
      encoded <- lapply(keys, function(k) list(valueReference = encode_cloud(args[[k]], st)))
      invocation$arguments <- named_list(encoded, keys)
      list(functionInvocationValue = invocation)
    },
    "function" = list(functionDefinitionValue = list(
      argumentNames = as.list(node$arg_names),
      body = encode_cloud(node$body, st)
    )),
    cli::cli_abort("Unknown node kind {.val {node$kind}}.", call = NULL)
  )
}

# -- Pass 2: optimization ------------------------------------------------------

#' Optimize an encoded expression (port of `_ExpressionOptimizer`)
#' @keywords internal
#' @noRd
optimize_expression <- function(result, values) {
  st <- new.env(parent = emptyenv())
  st$values <- values
  st$single <- find_single_uses(result, values)
  st$optimized <- list()
  st$refmap <- new.env(parent = emptyenv())
  st$n <- 0L
  res <- optimize_referred(result, st)
  list(result = res, values = named_list(st$optimized, names(st$optimized)))
}

#' @keywords internal
#' @noRd
optimize_referred <- function(ref, st) {
  mapped <- st$refmap[[ref]]
  if (!is.null(mapped)) return(mapped)
  mapped <- as.character(st$n)
  st$n <- st$n + 1L
  assign(ref, mapped, envir = st$refmap)
  value <- optimize_value(st$values[[ref]], 0, st)
  st$optimized[[mapped]] <- value
  mapped
}

#' @keywords internal
#' @noRd
optimize_value <- function(value, depth, st) {
  nm <- names(value)
  if (any(c("constantValue", "integerValue", "bytesValue", "argumentReference") %in% nm)) {
    return(value)
  }
  if ("arrayValue" %in% nm) {
    opt <- lapply(value$arrayValue$values, optimize_value, depth = depth + 3, st = st)
    if (all(vapply(opt, is_constant_node, logical(1)))) {
      return(list(constantValue = lapply(opt, function(v) v[["constantValue"]])))
    }
    return(list(arrayValue = list(values = opt)))
  }
  if ("dictionaryValue" %in% nm) {
    vals <- value$dictionaryValue$values
    opt <- lapply(vals, optimize_value, depth = depth + 3, st = st)
    opt <- named_list(opt, names(vals))
    if (all(vapply(opt, is_constant_node, logical(1)))) {
      constants <- lapply(opt, function(v) v[["constantValue"]])
      return(list(constantValue = named_list(constants, names(vals))))
    }
    return(list(dictionaryValue = list(values = opt)))
  }
  if ("functionDefinitionValue" %in% nm) {
    fd <- value$functionDefinitionValue
    return(list(functionDefinitionValue = list(
      argumentNames = fd$argumentNames,
      body = optimize_referred(fd$body, st)
    )))
  }
  if ("functionInvocationValue" %in% nm) {
    fi <- value$functionInvocationValue
    out <- list()
    if (!is.null(fi$functionName)) {
      out$functionName <- fi$functionName
    } else {
      out$functionReference <- optimize_referred(fi$functionReference, st)
    }
    args <- lapply(fi$arguments, optimize_value, depth = depth + 3, st = st)
    out$arguments <- named_list(args, names(fi$arguments))
    return(list(functionInvocationValue = out))
  }
  if ("valueReference" %in% nm) {
    ref <- value$valueReference
    referenced <- st$values[[ref]]
    if (ref %in% st$single && depth < .gee_depth_limit) {
      return(optimize_value(referenced, depth, st))
    }
    if (is_always_liftable(referenced)) {
      return(referenced)
    }
    return(list(valueReference = optimize_referred(ref, st)))
  }
  cli::cli_abort("Cannot optimize an unknown value node.", call = NULL)
}

#' @keywords internal
#' @noRd
is_constant_node <- function(value) {
  "constantValue" %in% names(value)
}

#' Null, boolean and numeric constants and argument references are inlined
#' wherever they are referenced; strings only when used once.
#' @keywords internal
#' @noRd
is_always_liftable <- function(value) {
  if ("constantValue" %in% names(value)) {
    v <- value[["constantValue"]]
    return(is.null(v) || (is.atomic(v) && length(v) == 1 && (is.logical(v) || is.numeric(v))))
  }
  "argumentReference" %in% names(value)
}

#' Names of the values that are referenced exactly once
#' @keywords internal
#' @noRd
find_single_uses <- function(result, values) {
  counts <- new.env(parent = emptyenv())
  bump <- function(ref) {
    counts[[ref]] <- (counts[[ref]] %||% 0L) + 1L
  }
  bump(result)
  visited <- new.env(parent = emptyenv())

  visit <- function(reference, value) {
    if (!is.null(reference)) {
      if (!is.null(visited[[reference]])) return(invisible())
      assign(reference, TRUE, envir = visited)
    }
    nm <- names(value)
    # Count the reference contained in this node, if any.
    if ("functionDefinitionValue" %in% nm) {
      bump(value$functionDefinitionValue$body)
    } else if ("functionInvocationValue" %in% nm) {
      fr <- value$functionInvocationValue$functionReference
      if (!is.null(fr)) bump(fr)
    } else if ("valueReference" %in% nm) {
      bump(value$valueReference)
    }
    # Recurse into children.
    if ("arrayValue" %in% nm) {
      for (v in value$arrayValue$values) visit(NULL, v)
    } else if ("dictionaryValue" %in% nm) {
      d <- value$dictionaryValue$values
      for (k in sort_keys(names(d))) visit(NULL, d[[k]])
    } else if ("functionDefinitionValue" %in% nm) {
      body <- value$functionDefinitionValue$body
      visit(body, values[[body]])
    } else if ("functionInvocationValue" %in% nm) {
      fi <- value$functionInvocationValue
      if (!is.null(fi$functionReference)) {
        visit(fi$functionReference, values[[fi$functionReference]])
      }
      for (k in sort_keys(names(fi$arguments))) visit(NULL, fi$arguments[[k]])
    } else if ("valueReference" %in% nm) {
      visit(value$valueReference, values[[value$valueReference]])
    }
    invisible()
  }

  visit(result, values[[result]])
  refs <- ls(counts, all.names = TRUE)
  refs[vapply(refs, function(r) counts[[r]] == 1L, logical(1))]
}

#' Number of function definitions in an optimized expression
#'
#' Port of `CountFunctions` in `customfunction.py`; used to name the arguments
#' of user functions deterministically.
#' @keywords internal
#' @noRd
count_functions <- function(expression) {
  count_node <- function(node) {
    nm <- names(node)
    if ("functionDefinitionValue" %in% nm) return(1L)
    if ("arrayValue" %in% nm) return(count_nodes(node$arrayValue$values))
    if ("dictionaryValue" %in% nm) return(count_nodes(node$dictionaryValue$values))
    if ("functionInvocationValue" %in% nm) return(count_nodes(node$functionInvocationValue$arguments))
    0L
  }
  count_nodes <- function(nodes) {
    sum(vapply(nodes, count_node, integer(1)))
  }
  count_nodes(expression$values)
}
