# Scales the input so that the range of input values \[min, max\] becomes \[0, 1\]

Scales the input so that the range of input values \[min, max\] becomes
\[0, 1\]. Values outside the range are NOT clamped. If min == max, 0 is
returned.

## Usage

``` r
gee_number_unit_scale(number, min, max)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- number:

  (`Number`)

- min:

  (`Float`)

- max:

  (`Float`)

## Value

A lazy Earth Engine object of type `Number`.

## Details

Calls the Earth Engine algorithm `Number.unitScale`.
