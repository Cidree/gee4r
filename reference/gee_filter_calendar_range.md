# Returns a filter that passes if the object's timestamp falls within the given range of a calendar...

Returns a filter that passes if the object's timestamp falls within the
given range of a calendar field. The \`month\`, \`day_of_year\`,
\`day_of_month\`, and \`day_of_week\` are 1-based. Times are assumed to
be in UTC. Weeks are assumed to begin on Monday as day 1. \<p\>If
\`end\` \< \`start\` then this tests for \`value\` \>= \`start\` OR
\`value\` \<= \`end\`, to allow for wrapping.

## Usage

``` r
gee_filter_calendar_range(start, end = NULL, field = NULL)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- start:

  (`Integer`) The start of the desired calendar field, inclusive.

- end:

  (`Integer`) The end of the desired calendar field, inclusive. Defaults
  to the same value as start. Optional.

- field:

  (`String`) The calendar field to filter over. Options are: \`year\`,
  \`month\`, \`hour\`, \`minute\`, \`day_of_year\`, \`day_of_month\`,
  and \`day_of_week\`. Optional. Server default: `"day_of_year"`.

## Value

A lazy Earth Engine object of type `Filter`.

## Details

Calls the Earth Engine algorithm `Filter.calendarRange`.
