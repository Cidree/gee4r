# Returns an ErrorMargin of the given type with the given value

Returns an ErrorMargin of the given type with the given value.

## Usage

``` r
gee_error_margin(value = NULL, unit = NULL)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- value:

  (`Float`) The maximum error value allowed by the margin. Ignored if
  the unit is 'infinite'. Optional.

- unit:

  (`String`) The unit of this margin: 'meters', 'projected' or
  'infinite'. Optional. Server default: `"meters"`.

## Value

A lazy Earth Engine object of type `ErrorMargin`.

## Details

Calls the Earth Engine algorithm `ErrorMargin`.
