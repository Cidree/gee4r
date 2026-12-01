# Sorts elements of each array pixel along one axis

Sorts elements of each array pixel along one axis.

## Usage

``` r
gee_image_array_sort(image, keys = NULL)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- image:

  (`Image<unknown bands>`) Array image to sort.

- keys:

  (`Image<unknown bands>`) Optional keys to sort by. If not provided,
  the values are used as the keys. The keys can only have multiple
  elements along one axis, which determines the direction to sort in.
  Optional.

## Value

A lazy Earth Engine object of type `Image`.

## Details

Calls the Earth Engine algorithm `Image.arraySort`.
