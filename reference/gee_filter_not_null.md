# Returns a filter that passes if all the named properties are not null

Returns a filter that passes if all the named properties are not null.

## Usage

``` r
gee_filter_not_null(properties)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- properties:

  (`List<String>`)

## Value

A lazy Earth Engine object of type `Filter`.

## Details

Calls the Earth Engine algorithm `Filter.notNull`.
