# On an element-wise basis, computes the signum function (sign) of the input; 0 if the input is 0, ...

On an element-wise basis, computes the signum function (sign) of the
input; 0 if the input is 0, 1 if the input is greater than 0, -1 if the
input is less than 0.

## Usage

``` r
gee_array_signum(input)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- input:

  (`Array`) The input array.

## Value

A lazy Earth Engine object of type `Array`.

## Details

Calls the Earth Engine algorithm `Array.signum`.
