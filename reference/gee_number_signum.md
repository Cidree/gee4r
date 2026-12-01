# Computes the signum function (sign) of the input; 0 if the input is 0, 1 if the input is greater ...

Computes the signum function (sign) of the input; 0 if the input is 0, 1
if the input is greater than 0, -1 if the input is less than 0.

## Usage

``` r
gee_number_signum(input)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- input:

  (`Number`) The input value.

## Value

A lazy Earth Engine object of type `Number`.

## Details

Calls the Earth Engine algorithm `Number.signum`.
