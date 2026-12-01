# Determines displacements required to register an image to a reference image while allowing local,...

Determines displacements required to register an image to a reference
image while allowing local, rubber sheet deformations. Displacements are
computed in the CRS of the reference image, at a scale dictated by the
lowest resolution of the following three projections: input image
projection, reference image projection, and requested projection. The
displacements are then transformed into the user-specified projection
for output.

## Usage

``` r
gee_image_displacement(
  image,
  reference_image,
  max_offset,
  projection = NULL,
  patch_width = NULL,
  stiffness = NULL
)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- image:

  (`Image<unknown bands>`) The image to register.

- reference_image:

  (`Image<unknown bands>`) The image to register to.

- max_offset:

  (`Float`) The maximum offset allowed when attempting to align the
  input images, in meters. Using a smaller value can reduce computation
  time significantly, but it must still be large enough to cover the
  greatest displacement within the entire image region.

- projection:

  (`Projection`) The projection in which to output displacement values.
  The default is the projection of the first band of the reference
  image. Optional.

- patch_width:

  (`Float`) Patch size for detecting image offsets, in meters. This
  should be set large enough to capture texture, as well as large enough
  that ignorable objects are small within the patch. Default is null.
  Patch size will be determined automatically if not provided. Optional.

- stiffness:

  (`Float`) Enforces a stiffness constraint on the solution. Valid
  values are in the range \[0,10\]. The stiffness is used for outlier
  rejection when determining displacements at adjacent grid points.
  Higher values move the solution towards a rigid transformation. Lower
  values allow more distortion or warping of the image during
  registration. Optional. Server default: `5`.

## Value

A lazy Earth Engine object of type `Image`.

## Details

Calls the Earth Engine algorithm `Image.displacement`.
