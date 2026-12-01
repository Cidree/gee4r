# Applies the Hough transform to an image

Applies the Hough transform to an image. For every input band, outputs a
band where lines are detected by thresholding the Hough transform with a
value of lineThreshold. \<p\>The output band is named \[input\]\_lines,
where \[input\] is the name of the original band. The defaults provided
for the parameters are intended as a starting point for use with UINT8
images.

## Usage

``` r
gee_algorithms_hough_transform(
  image,
  grid_size = NULL,
  input_threshold = NULL,
  line_threshold = NULL,
  smooth = NULL
)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- image:

  (`Image<unknown bands>`) The image to which to apply the transform.

- grid_size:

  (`Integer`) The size of the grid over which to perform the
  computation. Optional. Server default: `256`.

- input_threshold:

  (`Float`) Value threshold for input image. Pixels equal to or above
  this value are considered active. Optional. Server default: `64`.

- line_threshold:

  (`Float`) Threshold for line detection. Values equal to or above this
  threshold on the Hough transform are considered to be detected lines.
  Optional. Server default: `72`.

- smooth:

  (`Boolean`) Whether to smooth the Hough transform before line
  detection. Optional. Server default: `true`.

## Value

A lazy Earth Engine object of type `Image`.

## Details

Calls the Earth Engine algorithm `HoughTransform`.
