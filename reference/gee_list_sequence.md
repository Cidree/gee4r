# Generate a sequence of numbers from start to end (inclusive) in increments of step, or in count e...

Generate a sequence of numbers from start to end (inclusive) in
increments of step, or in count equally-spaced increments. If end is not
specified it is computed from start + step \* count, so at least one of
end or count must be specified.

## Usage

``` r
gee_list_sequence(start, end = NULL, step = NULL, count = NULL)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- start:

  (`Number`) The starting number.

- end:

  (`Number`) The ending number. Optional.

- step:

  (`Number`) The increment. Optional. Server default: `1`.

- count:

  (`Integer`) The number of increments. Optional.

## Value

A lazy Earth Engine object of type `List`.

## Details

Calls the Earth Engine algorithm `List.sequence`.
