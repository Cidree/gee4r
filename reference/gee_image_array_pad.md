# Pads the array values in each pixel to be a fixed length

Pads the array values in each pixel to be a fixed length. The pad value
will be appended to each array to extend it to given length along each
axis. All bands of the image must be array-valued and have the same
dimensions.

## Usage

``` r
gee_image_array_pad(image, lengths, pad = NULL)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- image:

  (`Image<unknown bands>`) Array image to pad.

- lengths:

  (`List<Integer>`) A list of desired lengths for each axis in the
  output arrays. Arrays that are already as large or larger than the
  given length will be unchanged along that axis.

- pad:

  (`Number`) The value to pad with. Optional. Server default: `0`.

## Value

A lazy Earth Engine object of type `Image`.

## Details

Calls the Earth Engine algorithm `Image.arrayPad`.
