# Separately reduces each position in array inputs of equal shape, producing an array output of the...

Separately reduces each position in array inputs of equal shape,
producing an array output of the same shape. \<p\>For example, with the
'sum' reducer applied to 5 arrays with shape 2x2, the output will be a
2x2 array, where each position is the sum of the 5 values at that
position.

## Usage

``` r
gee_reducer_for_each_element(reducer)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- reducer:

  (`Reducer`) The reducer to apply to each array element.

## Value

A lazy Earth Engine object of type `Reducer`.

## Details

Calls the Earth Engine algorithm `Reducer.forEachElement`.
