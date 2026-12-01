# Draw a vector collection for visualization using a simple style language

Draw a vector collection for visualization using a simple style
language.

## Usage

``` r
gee_collection_style(
  collection,
  color = NULL,
  point_size = NULL,
  point_shape = NULL,
  width = NULL,
  fill_color = NULL,
  style_property = NULL,
  neighborhood = NULL,
  line_type = NULL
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

  (`String`) A default color (CSS 3.0 color value e.g., 'FF0000' or
  'red') to use for drawing the features. Supports opacity (e.g.,
  'FF000088' for 50% transparent red). Optional. Server default:
  `"black"`.

- point_size:

  (`Integer`) The default size in pixels of the point markers. Optional.
  Server default: `3`.

- point_shape:

  (`String`) The default shape of the marker to draw at each point
  location. One of: \`circle\`, \`square\`, \`diamond\`, \`cross\`,
  \`plus\`, \`pentagram\`, \`hexagram\`, \`triangle\`, \`triangle_up\`,
  \`triangle_down\`, \`triangle_left\`, \`triangle_right\`,
  \`pentagon\`, \`hexagon\`, \`star5\`, \`star6\`. This argument also
  supports these Matlab marker abbreviations: \`o\`, \`s\`, \`d\`,
  \`x\`, \`+\`, \`p\`, \`h\`, \`^\`, \`v\`, \`\<\`, \`\>\`. Optional.
  Server default: `"circle"`.

- width:

  (`Float`) The default line width for lines and outlines for polygons
  and point shapes. Optional. Server default: `2`.

- fill_color:

  (`String`) The color for filling polygons and point shapes. Defaults
  to 'color' at 0.66 opacity. Optional.

- style_property:

  (`String`) A per-feature property expected to contain a dictionary.
  Values in the dictionary override any default values for that feature.
  Optional.

- neighborhood:

  (`Integer`) If styleProperty is used and any feature has a pointSize
  or width larger than the defaults, tiling artifacts can occur.
  Specifies the maximum neighborhood (pointSize + width) needed for any
  feature. Optional. Server default: `5`.

- line_type:

  (`String`) The default line style for lines and outlines of polygons
  and point shapes. Defaults to 'solid'. One of: solid, dotted, dashed.
  Optional. Server default: `"solid"`.

## Value

A lazy Earth Engine object of type `Image`.

## Details

Calls the Earth Engine algorithm `Collection.style`.
