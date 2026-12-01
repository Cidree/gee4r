# Returns the element at the specified position in list

Returns the element at the specified position in list. A negative index
counts backwards from the end of the list.

## Usage

``` r
gee_list_get(list, index)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- list:

  (`List<Object>`)

- index:

  (`Integer`)

## Value

A lazy Earth Engine object of type `Object`.

## Details

Calls the Earth Engine algorithm `List.get`.
