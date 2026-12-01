# Returns a reducer that collects its inputs into a FeatureCollection

Returns a reducer that collects its inputs into a FeatureCollection.

## Usage

``` r
gee_reducer_to_collection(property_names, num_optional = NULL)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- property_names:

  (`List<String>`) The property names that will be defined on each
  output feature; determines the number of reducer inputs.

- num_optional:

  (`Integer`) The last numOptional inputs will be considered optional;
  the other inputs must be non-null or the input tuple will be dropped.
  Optional. Server default: `0`.

## Value

A lazy Earth Engine object of type `Reducer`.

## Details

Calls the Earth Engine algorithm `Reducer.toCollection`.
