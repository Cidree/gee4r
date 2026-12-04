# -----------------------------------------------------------------------------
# Generate the R API from the Earth Engine algorithm list
#
# Run from the package root:
#
#   Rscript data-raw/generate_api.R
#
# Input:  data-raw/algorithms.json  (response of GET v1/projects/{p}/algorithms;
#         refresh it with data-raw/fetch_algorithms.R)
# Output: R/gen_classes.R      S7 classes for the remaining API types
#         R/gen_<group>.R      one exported function per public algorithm
#         R/sysdata.rda        `.gee_api`: signatures, `$` method tables,
#                              static namespaces and the algorithm tree
#
# Functions defined by hand in R/ (e.g. gee_image_select() with varargs) are
# not generated; the generator detects them by scanning the R/ files.
# Then run devtools::document().
# -----------------------------------------------------------------------------

`%||%` <- function(x, y) if (is.null(x)) y else x

to_snake <- function(x) {
  x <- gsub("([A-Z]+)([A-Z][a-z])", "\\1_\\2", x, perl = TRUE)
  x <- gsub("([a-z0-9])([A-Z])", "\\1_\\2", x, perl = TRUE)
  tolower(x)
}

base_type <- function(type) {
  base <- sub("<.*$", "", type %||% "")
  if (!nzchar(base)) "Object" else base
}

is_subtype <- function(first, second) {
  if (identical(first, second)) return(TRUE)
  switch(first,
    Element = second %in% c("Element", "Image", "Feature", "Collection", "ImageCollection", "FeatureCollection"),
    FeatureCollection = ,
    Collection = second %in% c("Collection", "ImageCollection", "FeatureCollection"),
    Object = TRUE,
    FALSE
  )
}

r_reserved <- c(
  "if", "else", "repeat", "while", "function", "for", "next", "break",
  "TRUE", "FALSE", "NULL", "Inf", "NaN", "NA", "NA_integer_", "NA_real_",
  "NA_character_", "NA_complex_", "in"
)

r_arg_name <- function(x) {
  x <- to_snake(x)
  ifelse(x %in% r_reserved, paste0(x, "_"), x)
}

quote_name <- function(x) {
  ifelse(make.names(x) == x & !x %in% r_reserved, x, paste0("`", x, "`"))
}

rd_escape <- function(x) {
  x <- gsub("\\", "\\\\", x, fixed = TRUE)
  x <- gsub("%", "\\%", x, fixed = TRUE)
  x <- gsub("{", "\\{", x, fixed = TRUE)
  x <- gsub("}", "\\}", x, fixed = TRUE)
  x <- gsub("@", "@@", x, fixed = TRUE)
  x
}

# Non-ASCII characters in the algorithm descriptions break the PDF manual
# (pdflatex), so they are written in ASCII.
ascii_map <- c(
  "ᵈᵉᵍʳᵉᵉ" = "^degree",
  "×" = " * ", "γ" = "gamma", "β" = "beta", "σ" = "sigma",
  "π" = "pi", "μ" = "mu", "≥" = ">=", "≤" = "<=",
  "−" = "-", "′" = "'", "²" = "^2", "₀" = "0"
)
to_ascii <- function(x) {
  for (k in names(ascii_map)) x <- gsub(k, ascii_map[[k]], x, fixed = TRUE)
  x <- iconv(x, "UTF-8", "ASCII//TRANSLIT")
  if (anyNA(x) || any(grepl("[^\\x01-\\x7F]", x, perl = TRUE))) {
    stop("Non-ASCII text left in an algorithm description: add it to `ascii_map`.")
  }
  x
}

# Description text (HTML from the Earth Engine docs) as Rd: paragraphs for
# <p>, <br> and lists, "- " for list items, \strong{} for <b>. With
# `inline = TRUE` (titles, arguments) everything stays on one line. Other
# "<...>" (types such as <Object>, placeholders) are kept as text.
rd_text <- function(x, inline = FALSE) {
  x <- to_ascii(x)
  x <- gsub("<b>(.*?)</b>", "\001\\1\002", x, perl = TRUE, ignore.case = TRUE)
  x <- gsub("</?b>", "", x, ignore.case = TRUE)
  x <- gsub("</li>", "", x, ignore.case = TRUE)
  x <- gsub("<li>", "\003", x, ignore.case = TRUE)
  x <- gsub("<(p|br|ul|ol)\\s*/?>|</(p|ul|ol)>", "\004", x, perl = TRUE, ignore.case = TRUE)
  x <- rd_escape(x)
  x <- gsub("\001", "\\strong{", gsub("\002", "}", x, fixed = TRUE), fixed = TRUE)
  if (inline) {
    x <- gsub("\003", " - ", x, fixed = TRUE)
    x <- gsub("\004", " ", x, fixed = TRUE)
    return(trimws(gsub("\\s+", " ", x)))
  }
  x <- gsub("\003", "\n\n- ", x, fixed = TRUE)
  x <- gsub("\004", "\n\n", x, fixed = TRUE)
  x <- gsub("[ \t]*\n[ \t]*", "\n", x)
  x <- gsub("\n{3,}", "\n\n", x)
  trimws(x)
}

roxy_wrap <- function(text, prefix = "#' ", exdent = 0) {
  lines <- unlist(lapply(strsplit(text, "\n", fixed = TRUE)[[1]], function(par) {
    if (!nzchar(trimws(par))) return("")
    strwrap(par, width = 78, exdent = exdent)
  }))
  paste0(prefix, lines)
}

first_sentence <- function(x) {
  x <- trimws(gsub("\\s+", " ", x))
  if (!nzchar(x)) return("")
  s <- regmatches(x, regexpr("^.*?[.!?](\\s|$)", x, perl = TRUE))
  s <- if (length(s) == 0) x else trimws(s)
  s <- sub("[.]$", "", s)
  if (nchar(s) > 100) s <- paste0(substr(s, 1, 97), "...")
  s
}

# -- Read the algorithm list ---------------------------------------------------

raw <- jsonlite::read_json("data-raw/algorithms.json")$algorithms
algs <- lapply(raw, function(a) {
  list(
    name = sub("^algorithms/", "", a$name),
    description = a$description %||% "",
    returns = a$returnType %||% "Object",
    args = lapply(a$arguments %||% list(), function(g) {
      list(
        name = g$argumentName,
        type = g$type %||% "Object",
        optional = isTRUE(g$optional),
        default = g$defaultValue,
        description = g$description %||% ""
      )
    }),
    hidden = isTRUE(a$hidden),
    deprecated = isTRUE(a$deprecated),
    deprecation_reason = a$deprecationReason
  )
})
names(algs) <- vapply(algs, `[[`, "", "name")
algs <- algs[order(names(algs), method = "radix")]
alg_names <- names(algs)
parts <- strsplit(alg_names, ".", fixed = TRUE)
valid <- vapply(parts, function(p) all(grepl("^[A-Za-z_][A-Za-z0-9_]*$", p)), logical(1))

# -- Classes -------------------------------------------------------------------

handwritten_classes <- c(
  "ComputedObject", "Element", "Image", "Feature", "Collection", "ImageCollection",
  "FeatureCollection", "Geometry", "Number", "String", "List", "Dictionary", "Date",
  "Function"
)
prefixes <- unique(vapply(parts, `[`, "", 1))
return_types <- unique(vapply(algs, function(a) base_type(a$returns), ""))
generated_classes <- sort(setdiff(intersect(prefixes, return_types), c(handwritten_classes, "Object")))
generated_classes <- generated_classes[grepl("^[A-Za-z][A-Za-z0-9]*$", generated_classes)]
all_classes <- c(handwritten_classes, generated_classes)
multi_prefixes <- unique(vapply(parts[lengths(parts) > 1], `[`, "", 1))

# -- Hand-written functions (not generated) ------------------------------------

r_files <- list.files("R", pattern = "[.]R$", full.names = TRUE)
r_files <- r_files[!grepl("^gen_", basename(r_files))]
handwritten_fns <- unique(unlist(lapply(r_files, function(f) {
  m <- regmatches(readLines(f), regexec("^(gee_[A-Za-z0-9_.]+) <- function", readLines(f)))
  vapply(m[lengths(m) > 0], `[`, "", 2)
})))

# -- Map each algorithm to an R function, class and method ---------------------

info <- lapply(seq_along(algs), function(i) {
  a <- algs[[i]]
  p <- parts[[i]]
  if (!valid[i]) {
    return(list(r_function = NA_character_, class = NA_character_, method = NA_character_,
                prefix = NA_character_, group = NA_character_, instance = FALSE))
  }
  prefix <- p[1]
  cls <- if (length(p) == 2) p[1] else NA_character_
  method <- if (length(p) == 2) p[2] else NA_character_
  if (length(p) == 2 && p[1] == "AggregateFeatureCollection") {
    cls <- "Collection"
    method <- paste0("aggregate_", p[2])
  }
  if (length(p) == 2 && p[1] == "reduce") {
    cls <- "ImageCollection"
  }
  if (length(p) == 1) {
    r_function <- if (p %in% c(all_classes, multi_prefixes)) {
      paste0("gee_", to_snake(p))
    } else {
      paste0("gee_algorithms_", to_snake(p))
    }
    group <- "algorithms"
  } else {
    r_parts <- if (!is.na(cls)) c(cls, method) else p
    r_function <- paste0("gee_", paste(to_snake(r_parts), collapse = "_"))
    group <- to_snake(if (!is.na(cls)) cls else prefix)
  }
  first_type <- if (length(a$args) > 0) base_type(a$args[[1]]$type) else NA_character_
  instance <- !is.na(cls) && cls %in% all_classes && !is.na(first_type) && is_subtype(first_type, cls)
  list(r_function = r_function, class = cls, method = method, prefix = prefix,
       group = group, instance = instance)
})
names(info) <- alg_names

r_fun <- vapply(info, `[[`, "", "r_function")
hidden <- vapply(algs, `[[`, TRUE, "hidden")
generate <- !is.na(r_fun) & !hidden & !r_fun %in% handwritten_fns

# Collisions between generated names: keep the camelCase original and drop
# the snake_case alias (e.g. Image.bitwiseAnd vs Image.bitwise_and).
dups <- unique(r_fun[generate][duplicated(r_fun[generate])])
for (d in dups) {
  idx <- which(generate & r_fun == d)
  has_underscore <- grepl("_", vapply(info[idx], `[[`, "", "method"))
  keep <- if (any(!has_underscore)) idx[!has_underscore][1] else idx[1]
  drop <- setdiff(idx, keep)
  message("Name collision ", d, ": keeping ", alg_names[keep], ", dropping ", paste(alg_names[drop], collapse = ", "))
  generate[drop] <- FALSE
}
stopifnot(!anyDuplicated(r_fun[generate]))

# -- Write gen_classes.R -------------------------------------------------------

header <- c(
  "# Generated by data-raw/generate_api.R from data-raw/algorithms.json.",
  "# Do not edit by hand.",
  ""
)
unlink(list.files("R", pattern = "^gen_.*[.]R$", full.names = TRUE))
writeLines(
  c(header, sprintf('gee_register_class("%s")', generated_classes)),
  "R/gen_classes.R"
)

# -- Write one file per group ---------------------------------------------------

concept_of <- function(i) {
  if (identical(i$group, "algorithms")) return("Other algorithms")
  paste(if (!is.na(i$class)) i$class else i$prefix, "algorithms")
}

gen_function <- function(name) {
  a <- algs[[name]]
  i <- info[[name]]
  args <- a$args
  r_args <- r_arg_name(vapply(args, `[[`, "", "name"))
  plain <- gsub("</?(b|p|br|ul|ol|li)\\s*/?>", " ", to_ascii(a$description), perl = TRUE, ignore.case = TRUE)
  title <- first_sentence(plain)
  if (!nzchar(title)) title <- name
  desc <- rd_text(a$description)
  doc <- c(
    roxy_wrap(rd_escape(title)),
    "#'",
    if (nzchar(desc)) c(roxy_wrap(desc), "#'"),
    roxy_wrap(sprintf("Calls the Earth Engine algorithm \\code{%s}.", name)),
    if (a$deprecated) c("#'", roxy_wrap(paste0(
      "\\strong{Deprecated}. ", rd_text(a$deprecation_reason %||% "", inline = TRUE)
    ))),
    "#'"
  )
  for (k in seq_along(args)) {
    g <- args[[k]]
    type <- rd_escape(g$type)
    d <- trimws(g$description)
    d <- if (nzchar(d)) rd_text(d, inline = TRUE) else ""
    opt <- if (g$optional) {
      def <- if (!is.null(g$default)) {
        paste0(" Server default: \\code{", rd_escape(as.character(jsonlite::toJSON(g$default, auto_unbox = TRUE))), "}.")
      } else {
        ""
      }
      paste0(" Optional.", def)
    } else {
      ""
    }
    doc <- c(doc, roxy_wrap(paste0("@param ", r_args[k], " (\\code{", type, "}) ", d, opt), exdent = 2))
  }
  ret <- rd_escape(base_type(a$returns))
  doc <- c(
    doc,
    paste0("#' @return A lazy Earth Engine object of type \\code{", ret, "}."),
    paste0("#' @concept ", concept_of(i)),
    "#' @source Earth Engine API reference",
    "#'   (\\url{https://developers.google.com/earth-engine/apidocs}),",
    "#'   (c) Google LLC, licensed under CC BY 4.0.",
    "#' @noMd",
    "#' @export"
  )
  sig <- vapply(seq_along(args), function(k) {
    if (args[[k]]$optional) paste0(r_args[k], " = NULL") else r_args[k]
  }, "")
  required <- r_args[!vapply(args, `[[`, TRUE, "optional")]
  call_args <- vapply(seq_along(args), function(k) {
    paste0(quote_name(args[[k]]$name), " = ", r_args[k])
  }, "")
  body <- c(
    paste0(i$r_function, " <- function(", paste(sig, collapse = ", "), ") {"),
    if (length(required) > 0) paste0("  rlang::check_required(", required, ")"),
    if (length(call_args) == 0) {
      paste0('  gee_invoke("', name, '")')
    } else {
      c(
        paste0('  gee_invoke(\n    "', name, '",'),
        paste0("    ", call_args, c(rep(",", length(call_args) - 1), "")),
        "  )"
      )
    },
    "}"
  )
  c(doc, body, "")
}

groups <- vapply(info, `[[`, "", "group")
for (g in sort(unique(groups[generate]))) {
  nms <- alg_names[generate & groups == g]
  lines <- c(header, unlist(lapply(nms, gen_function)))
  writeLines(lines, file.path("R", paste0("gen_", g, ".R")))
}

# -- Build the signature table and method tables --------------------------------

signatures <- lapply(alg_names, function(name) {
  a <- algs[[name]]
  list(
    returns = a$returns,
    args = lapply(a$args, function(g) list(name = g$name, type = g$type, optional = g$optional)),
    hidden = a$hidden,
    deprecated = a$deprecated,
    deprecation_reason = a$deprecation_reason,
    r_function = if (generate[[name]] || r_fun[[name]] %in% handwritten_fns) r_fun[[name]] else NULL,
    description = first_sentence(a$description)
  )
})
names(signatures) <- alg_names

python_keywords <- c("and", "or", "not", "in", "is", "if", "else", "lambda", "for", "from")
methods <- list()
statics <- list()
for (name in alg_names[valid]) {
  i <- info[[name]]
  if (is.na(i$method)) next
  m <- i$method
  if (i$instance) {
    if (is.null(methods[[i$class]]) || !m %in% names(methods[[i$class]]) || i$prefix == i$class) {
      methods[[i$class]][m] <- name
      if (m %in% python_keywords) methods[[i$class]][tools::toTitleCase(m)] <- name
    }
  }
  # Static access: gee$<Prefix>$<method>, and gee$<Class>$<method> for
  # remapped prefixes (reduce.* -> ImageCollection).
  for (ns in unique(c(i$prefix, i$class))) {
    method_name <- if (ns == i$prefix) parts[[match(name, alg_names)]][2] else m
    if (is.null(statics[[ns]]) || !method_name %in% names(statics[[ns]]) || ns == i$prefix) {
      statics[[ns]][method_name] <- name
      if (method_name %in% python_keywords) statics[[ns]][tools::toTitleCase(method_name)] <- name
    }
  }
}
methods <- lapply(methods, function(x) x[order(names(x), method = "radix")])
statics <- lapply(statics, function(x) x[order(names(x), method = "radix")])

# Algorithm tree for gee$Algorithms: names not reachable as gee$<Prefix>$<m>
# or as a constructor (1-part names that are also prefixes).
set_in <- function(x, path, value) {
  if (length(path) == 1) {
    x[[path]] <- value
    return(x)
  }
  sub <- x[[path[1]]]
  if (!is.list(sub)) sub <- list()
  x[[path[1]]] <- set_in(sub, path[-1], value)
  x
}
tree <- list()
for (k in which(valid & !hidden)) {
  p <- parts[[k]]
  if (length(p) == 2) next
  if (length(p) == 1 && p %in% c(multi_prefixes, all_classes)) next
  tree <- set_in(tree, p, alg_names[k])
}

.gee_api <- list(
  algorithms = signatures,
  methods = methods,
  statics = statics,
  tree = tree,
  source = "data-raw/algorithms.json",
  n_algorithms = length(alg_names)
)
save(.gee_api, file = "R/sysdata.rda", compress = "xz", version = 2)

message(
  "Generated ", sum(generate), " functions in ",
  length(unique(groups[generate])), " files; ",
  length(generated_classes), " generated classes; ",
  length(alg_names), " algorithms in the signature table."
)
