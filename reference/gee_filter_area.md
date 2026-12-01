# Returns a filter that passes if the specified geometry has an area within the given range (inclus...

Returns a filter that passes if the specified geometry has an area
within the given range (inclusive).

## Usage

``` r
gee_filter_area(min, max, max_error = NULL, geometry_selector = NULL)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- min:

  (`Float`) Minimum area in square meters (inclusive).

- max:

  (`Float`) Maximum area in square meters (inclusive).

- max_error:

  (`ErrorMargin`) The maximum allowed error for computing the geometry's
  area. Optional.

- geometry_selector:

  (`String`) The name of the geometry property to use for filtering.
  Leave blank or use '.geo' to operate on the object's geometry.
  Optional.

## Value

A lazy Earth Engine object of type `Filter`.

## Details

Calls the Earth Engine algorithm `Filter.area`.
