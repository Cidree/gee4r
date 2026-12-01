# Filters a list to only the elements that match the given filter

Filters a list to only the elements that match the given filter. To
filter list items that aren't images or features, test a property named
'item', e.g., ee.Filter.gt('item', 3).

## Usage

``` r
gee_list_filter(list, filter)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- list:

  (`List<Object>`)

- filter:

  (`Filter`)

## Value

A lazy Earth Engine object of type `List`.

## Details

Calls the Earth Engine algorithm `List.filter`.
