# Separates aggregate inputs (Arrays, Lists, or Dictionaries) into individual items that are then e...

Separates aggregate inputs (Arrays, Lists, or Dictionaries) into
individual items that are then each passed to the specified reducer.
When used on dictionaries, the dictionary keys are ignored.
Non-aggregated inputs (e.g., Numbers or Strings) are passed to the
underlying reducer directly.

## Usage

``` r
gee_reducer_disaggregate(reducer, axis = NULL)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- reducer:

  (`Reducer`) The reducer for which to disaggregate inputs.

- axis:

  (`Integer`) If specified, indicates an array axis along which to
  disaggregate. If not specified, arrays are completely disaggregated.
  Ignored for non-array types. Optional.

## Value

A lazy Earth Engine object of type `Reducer`.

## Details

Calls the Earth Engine algorithm `Reducer.disaggregate`.
