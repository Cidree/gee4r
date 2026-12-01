# Inserts element at the specified position in list

Inserts element at the specified position in list. A negative index
counts backwards from the end of the list.

## Usage

``` r
gee_list_insert(list, index, element)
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

Calls the Earth Engine algorithm `List.insert`.
