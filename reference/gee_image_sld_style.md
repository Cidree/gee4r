# Styles a raster input with the provided OGC SLD styling

Styles a raster input with the provided OGC SLD styling.

## Usage

``` r
gee_image_sld_style(input, sld_xml)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- input:

  (`Image<unknown bands>`) The image to render using the SLD.

- sld_xml:

  (`String`) The OGC SLD 1.0 or 1.1 document (or fragment).

## Value

A lazy Earth Engine object of type `Image`.

## Details

Points of note:

\- OGC SLD 1.0 and OGC SE 1.1 are supported.

\- The XML document passed in can be complete, or just the
SldRasterSymbolizer element and down.

\- Exactly one SldRasterSymbolizer is required.

\- Bands may be selected by their proper Earth Engine names or using
numeric identifiers ("1", "2", ...). Proper Earth Engine names are tried
first.

\- The Histogram and Normalize contrast stretch mechanisms are
supported.

\- The type="values", type="intervals" and type="ramp" attributes for
ColorMap element in SLD 1.0 (GeoServer extensions) are supported.

\- Opacity is only taken into account when it is 0.0 (transparent).
Non-zero opacity values are treated as completely opaque.

\- The OverlapBehavior definition is currently ignored.

\- The ShadedRelief mechanism is not currently supported.

\- The ImageOutline mechanism is not currently supported.

\- The Geometry element is ignored.

The output image will have histogram_bandname metadata if histogram
equalization or normalization is requested.

Calls the Earth Engine algorithm `Image.sldStyle`.
