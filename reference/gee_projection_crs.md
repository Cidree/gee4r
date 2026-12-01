# Returns the authority code (e.g., 'EPSG:4326') for the base coordinate system of this projection,...

Returns the authority code (e.g., 'EPSG:4326') for the base coordinate
system of this projection, or null if the base coordinate system is not
found in any available database.

## Usage

``` r
gee_projection_crs(projection)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- projection:

  (`Projection`)

## Value

A lazy Earth Engine object of type `String`.

## Details

Calls the Earth Engine algorithm `Projection.crs`.
