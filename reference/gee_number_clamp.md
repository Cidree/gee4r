# Clamps the value to lie within the range of min to max

Clamps the value to lie within the range of min to max.

## Usage

``` r
gee_number_clamp(number, min, max)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- number:

  (`Number`)

- min:

  (`Float`) The minimum value to clamp to.

- max:

  (`Float`) The maximum value to clamp to.

## Value

A lazy Earth Engine object of type `Number`.

## Details

Calls the Earth Engine algorithm `Number.clamp`.
