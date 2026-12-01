# Projects the array in each pixel to a lower dimensional space by specifying the axes to retain

Projects the array in each pixel to a lower dimensional space by
specifying the axes to retain. Dropped axes must be at most length 1.

## Usage

``` r
gee_image_array_project(input, axes)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- input:

  (`Image<unknown bands>`) Input image.

- axes:

  (`List<Integer>`) The axes to retain. Other axes will be discarded and
  must be at most length 1.

## Value

A lazy Earth Engine object of type `Image`.

## Details

Calls the Earth Engine algorithm `Image.arrayProject`.
