# Map an algorithm over a dictionary

Map an algorithm over a dictionary. The algorithm is expected to take 2
arguments, a key from the existing dictionary and the value it
corresponds to, and return a new value for the given key. If the
algorithm returns null, the key is dropped.

## Usage

``` r
gee_dictionary_map(dictionary, base_algorithm)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- dictionary:

  (`Dictionary<Object>`)

- base_algorithm:

  (`Algorithm`)

## Value

A lazy Earth Engine object of type `Dictionary`.

## Details

Calls the Earth Engine algorithm `Dictionary.map`.
