# Returns the geometry at the specified position in list

Returns the geometry at the specified position in list. A negative index
counts backwards from the end of the list. If the value is not a
geometry, an error will occur.

## Usage

``` r
gee_list_get_geometry(list, index)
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

A lazy Earth Engine object of type `Geometry`.

## Details

Calls the Earth Engine algorithm `List.getGeometry`.
