# Serialize an Earth Engine object

Converts the lazy expression graph of an Earth Engine object to the JSON
`Expression` that is sent to the REST API. Useful for debugging and for
comparing with the Python or JavaScript clients.

## Usage

``` r
gee_serialize(x, pretty = FALSE)
```

## Arguments

- x:

  An Earth Engine object (or any value that can be encoded).

- pretty:

  Logical. Pretty-print the JSON?

## Value

A JSON string (class `json`).

## See also

Other low-level:
[`gee`](https://cidree.github.io/gee4r/reference/gee.md),
[`gee_algorithms()`](https://cidree.github.io/gee4r/reference/gee_algorithms.md),
[`gee_call()`](https://cidree.github.io/gee4r/reference/gee_call.md)

## Examples

``` r
gee_image("USGS/SRTMGL1_003") |>
  gee_serialize(pretty = TRUE)
#> {
#>   "result": "0",
#>   "values": {
#>     "0": {
#>       "functionInvocationValue": {
#>         "functionName": "Image.load",
#>         "arguments": {
#>           "id": {
#>             "constantValue": "USGS/SRTMGL1_003"
#>           }
#>         }
#>       }
#>     }
#>   }
#> } 
```
