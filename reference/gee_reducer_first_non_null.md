# Returns a Reducer that returns the first of its non-null inputs

Returns a Reducer that returns the first of its non-null inputs. Where
applicable, the output name is "first".

## Usage

``` r
gee_reducer_first_non_null()
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Value

A lazy Earth Engine object of type `Reducer`.

## Details

Calls the Earth Engine algorithm `Reducer.firstNonNull`.
