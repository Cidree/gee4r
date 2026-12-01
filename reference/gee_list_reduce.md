# Apply a reducer to a list

Apply a reducer to a list. If the reducer takes more than 1 input, then
each element in the list is assumed to be a list of inputs. If the
reducer returns a single output, it is returned directly, otherwise
returns a dictionary containing the named reducer outputs.

## Usage

``` r
gee_list_reduce(list, reducer)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- list:

  (`List<Object>`)

- reducer:

  (`Reducer`)

## Value

A lazy Earth Engine object of type `Object`.

## Details

Calls the Earth Engine algorithm `List.reduce`.
