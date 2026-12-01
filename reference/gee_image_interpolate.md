# Interpolates each point in the first band of the input image into the piecewise-linear function s...

Interpolates each point in the first band of the input image into the
piecewise-linear function specified by the x and y arrays. The x values
must be strictly increasing. If an input point is less than the first or
greater than the last x value, then the output is specified by the
"behavior" argument: \<ol\> \<li\>"extrapolate" specifies the output
value is extrapolated from the two nearest points. \<li\>"clamp"
specifies the output value is taken from the nearest point.
\<li\>"input" specifies the output value is copied from the input.
\<li\>"mask" specifies the output value is masked. \</ol\>

## Usage

``` r
gee_image_interpolate(image, x, y, behavior = NULL)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- image:

  (`Image<unknown bands>`) The image to which the interpolation is
  applied.

- x:

  (`List<Float>`) The x axis (input) values in the piecewise function.

- y:

  (`List<Float>`) The y axis (output) values in the piecewise function.

- behavior:

  (`String`) The behavior for points that are outside of the range of
  the supplied function. Options are: 'extrapolate', 'clamp', 'mask', or
  'input'. Optional. Server default: `"extrapolate"`.

## Value

A lazy Earth Engine object of type `Image`.

## Details

Calls the Earth Engine algorithm `Image.interpolate`.
