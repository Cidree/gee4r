# Starting at the start index, removes count elements from list and inserts the contents of other a...

Starting at the start index, removes count elements from list and
inserts the contents of other at that location. If start is negative, it
counts backwards from the end of the list.

## Usage

``` r
gee_list_splice(list, start, count, other = NULL)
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

- count:

  (`Integer`)

- other:

  (`List<Object>`) Optional.

## Value

A lazy Earth Engine object of type `List`.

## Details

Calls the Earth Engine algorithm `List.splice`.
