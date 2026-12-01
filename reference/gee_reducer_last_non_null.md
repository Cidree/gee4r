# Returns a Reducer that returns the last of its non-null inputs

Returns a Reducer that returns the last of its non-null inputs. Where
applicable, the output name is "last".

## Usage

``` r
gee_reducer_last_non_null()
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Value

A lazy Earth Engine object of type `Reducer`.

## Details

Calls the Earth Engine algorithm `Reducer.lastNonNull`.
