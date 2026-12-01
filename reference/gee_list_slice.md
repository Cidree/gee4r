# Returns a portion of list between the start index, inclusive, and end index, exclusive

Returns a portion of list between the start index, inclusive, and end
index, exclusive. Negative values for start or end count backwards from
the end of the list. Values greater than the size of the list are legal
but are truncated to the size of list.

## Usage

``` r
gee_list_slice(list, start, end = NULL, step = NULL)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- list:

  (`List<Object>`)

- start:

  (`Integer`)

- end:

  (`Integer`) Optional.

- step:

  (`Integer`) Optional.

## Value

A lazy Earth Engine object of type `List`.

## Details

Calls the Earth Engine algorithm `List.slice`.
