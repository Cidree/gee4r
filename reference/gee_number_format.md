# Convert a number to a string using printf-style formatting

Convert a number to a string using printf-style formatting.

## Usage

``` r
gee_number_format(number, pattern = NULL)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- number:

  (`Number`) The number to convert to a string.

- pattern:

  (`String`) A printf-style format string. For example, '%.2f' produces
  numbers formatted like '3.14', and '%05d' produces numbers formatted
  like '00042'. The format string must satisfy the following criteria:
  \<ol\> \<li\>Zero or more prefix characters.\</li\> \<li\>Exactly one
  '%'.\</li\> \<li\>Zero or more modifier characters in the set \[#-+
  0,(.\d\].\</li\> \<li\>Exactly one conversion character in the set
  \[sdoxXeEfgGaA\].\</li\> \<li\>Zero or more suffix
  characters.\</li\>\</ol\>For more about format strings, see
  https://docs.oracle.com/en/java/javase/11/docs/api/java.base/java/util/Formatter.html
  Optional. Server default: `"%s"`.

## Value

A lazy Earth Engine object of type `String`.

## Details

Calls the Earth Engine algorithm `Number.format`.
