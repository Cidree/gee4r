# Replaces the value at the specified position in list with element

Replaces the value at the specified position in list with element. A
negative index counts backwards from the end of the list.

## Usage

``` r
gee_list_set(list, index, element)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- list:

  (`List<Object>`)

- index:

  (`Integer`)

- element:

  (`Object`)

## Value

A lazy Earth Engine object of type `List`.

## Details

Calls the Earth Engine algorithm `List.set`.
