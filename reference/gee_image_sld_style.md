# Styles a raster input with the provided OGC SLD styling

Styles a raster input with the provided OGC SLD styling. \<p\>Points of
note: \<ul\> \<li\>OGC SLD 1.0 and OGC SE 1.1 are supported.\</li\>
\<li\>The XML document passed in can be complete, or just the
SldRasterSymbolizer element and down.\</li\> \<li\>Exactly one
SldRasterSymbolizer is required.\</li\> \<li\>Bands may be selected by
their proper Earth Engine names or using numeric identifiers ("1", "2",
...). Proper Earth Engine names are tried first.\</li\> \<li\>The
Histogram and Normalize contrast stretch mechanisms are
supported.\</li\> \<li\>The type="values", type="intervals" and
type="ramp" attributes for ColorMap element in SLD 1.0 (GeoServer
extensions) are supported.\</li\> \<li\>Opacity is only taken into
account when it is 0.0 (transparent). Non-zero opacity values are
treated as completely opaque.\</li\> \<li\>The OverlapBehavior
definition is currently ignored.\</li\> \<li\>The ShadedRelief mechanism
is not currently supported.\</li\> \<li\>The ImageOutline mechanism is
not currently supported.\</li\> \<li\>The Geometry element is
ignored.\</li\> \</ul\> The output image will have histogram_bandname
metadata if histogram equalization or normalization is requested.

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

Calls the Earth Engine algorithm `Image.sldStyle`.
