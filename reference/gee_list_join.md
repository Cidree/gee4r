# Returns a string containing the elements of the list joined together with the specified separator...

Returns a string containing the elements of the list joined together
with the specified separator between elements.\<p\>Note: The string form
of list elements which are not strings, numbers, or booleans is
currently not well-defined and subject to change.

## Usage

``` r
gee_list_join(list, separator = NULL)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- list:

  (`List<Object>`)

- separator:

  (`String`) Optional. Server default: `""`.

## Value

A lazy Earth Engine object of type `String`.

## Details

Calls the Earth Engine algorithm `List.join`.
