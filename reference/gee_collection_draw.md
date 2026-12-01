# Paints a vector collection for visualization

Paints a vector collection for visualization. Not intended for use as
input to other algorithms.

## Usage

``` r
gee_collection_draw(
  collection,
  color,
  point_radius = NULL,
  stroke_width = NULL
)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- collection:

  (`FeatureCollection`) The collection to draw.

- color:

  (`String`) A hex string in the format RRGGBB specifying the color to
  use for drawing the features.

- point_radius:

  (`Integer`) The radius in pixels of the point markers. Optional.
  Server default: `3`.

- stroke_width:

  (`Integer`) The width in pixels of lines and polygon borders.
  Optional. Server default: `2`.

## Value

A lazy Earth Engine object of type `Image`.

## Details

Calls the Earth Engine algorithm `Collection.draw`.
