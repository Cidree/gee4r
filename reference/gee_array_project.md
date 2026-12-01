# Projects an array to a lower dimensional space by specifying the axes to retain

Projects an array to a lower dimensional space by specifying the axes to
retain. Dropped axes must be at most length 1.

## Usage

``` r
gee_array_project(array, axes)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- array:

  (`Array`) Array to project.

- axes:

  (`List<Integer>`) The axes to project onto. Other axes will be
  discarded, and must be at most length 1.

## Value

A lazy Earth Engine object of type `Array`.

## Details

Calls the Earth Engine algorithm `Array.project`.
