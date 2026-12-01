# Transposes a list of lists, extracting the first element of each inner list into one list, the se...

Transposes a list of lists, extracting the first element of each inner
list into one list, the second elements into another, etc., up to the
length of the shortest inner list. The remaining items are discarded.
The result is a list of lists.

## Usage

``` r
gee_list_unzip(list)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- list:

  (`List<Object>`)

## Value

A lazy Earth Engine object of type `List`.

## Details

Calls the Earth Engine algorithm `List.unzip`.
