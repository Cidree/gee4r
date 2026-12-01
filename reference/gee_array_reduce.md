# Apply a reducer to an array by collapsing all the input values along each specified axis into a s...

Apply a reducer to an array by collapsing all the input values along
each specified axis into a single output value computed by the reducer.
\<p\>The output always has the same dimensionality as the input, and the
individual axes are affected as follows: \<p\>\<ul\>\<li\>The axes
specified in the 'axes' parameter have their length reduced to 1 (by
applying the reducer). \<li\>If the reducer has multiple inputs or
multiple outputs, the axis specified in 'fieldAxis' will be used to
provide the reducer's inputs and store the reducer's outputs.\<li\>All
other axes are unaffected (independent reductions are performed).\</ul\>

## Usage

``` r
gee_array_reduce(array, reducer, axes, field_axis = NULL)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- array:

  (`Array`) The array.

- reducer:

  (`Reducer`) The reducer to apply. Each of its outputs must be a
  number, not an array or other type.

- axes:

  (`List<Integer>`) The list of axes over which to reduce. The output
  will have a length of 1 in all these axes.

- field_axis:

  (`Integer`) The axis to use as the reducer's input and output fields.
  Only required if the reducer has multiple inputs or multiple outputs,
  in which case the axis must have length equal to the number of reducer
  inputs, and in the result it will have length equal to the number of
  reducer outputs. Optional.

## Value

A lazy Earth Engine object of type `Array`.

## Details

Calls the Earth Engine algorithm `Array.reduce`.
