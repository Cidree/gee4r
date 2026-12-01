# An implementation of the Composite 2 Change (C2C) algorithm

An implementation of the Composite 2 Change (C2C) algorithm. This
algorithm segments a time series using a piecewise linear fit with the
minimum number of segments required to fit the data within the given
maximum root mean squared error (RMSE). For each input band, the
algorithm returns the following output bands: \<ul\>
\<li\>\<b\>changeDate\</b\> (Array\[Double\]): The dates at which
changes are detected. The date format is determined by the dateFormat
argument. \<li\>\<b\>value\</b\> (Array\[Double\]): Value of the band at
each changeDate. \<li\>\<b\>magnitude\</b\> (Array\[Double\]): The
difference between the values before and after a change date. The first
magnitude is always NaN. \<li\>\<b\>duration\</b\> (Array\[Double\]):
The duration of the segment preceding the change date. The first
duration is always NaN. \<li\>\<b\>rate\</b\> (Array\[Double\]): Rate of
change of the data preceding the change date. The first rate is always
NaN. \</ul\> If \<b\>includePostMetrics\</b\> is true the following
variables are included per-band. \<ul\> \<li\>\<b\>postMagnitude\</b\>
(Array\[Double\]): The absolute difference between the value at the
start of the next segment and the value at the change date. The last
postMagnitude is always NaN. \<li\>\<b\>postDuration\</b\>
(Array\[Double\]): The duration of the segment following the change
date. The last postDuration is always NaN. \<li\>\<b\>postRate\</b\>
(Array\[Double\]): The rate of change of the data following the change
date. The last postRate is always NaN. \</ul\> If
\<b\>includeRegrowth\</b\> is true the following variables are included
per-band. \<ul\> \<li\>\<b\>indexRegrowth\</b\> (Array\[Double\]): The
difference between the value at the change date and the value five data
points after. \<li\>\<b\>recoveryIndicator\</b\> (Array\[Double\]): The
ratio of indexRegrowth to magnitude. \<li\>\<b\>regrowth60\</b\>
(Array\[Double\]): Time difference between the change date and the data
point where the series value is 60% of the pre-disturbance value.
\<li\>\<b\>regrowth80\</b\> (Array\[Double\]): Time difference between
the change date and the data point where the series value is 80% of the
pre-disturbance value. \<li\>\<b\>regrowth100\</b\> (Array\[Double\]):
Time difference between the change date and the data point where the
series value is 100% of the pre-disturbance value. \</ul\> See:
Hermosilla et al. (2015) https://doi.org/10.1016/j.rse.2014.11.005 for
further details on the original algorithm. Algorithm implementation can
be found on GitHub: https://github.com/saveriofrancini/C2C-GEE
Acknowledgements: FORWARDS and NextGenCarbon. \<p\>Citation: Txomin
Hermosilla, Michael A. Wulder, Joanne C. White, Nicholas C. Coops,
Daniel Coelho, Giovanni Ciatto, Noel Gorelick, and Saverio Francini. In
preparation. Image compositing, time-series change detection and
temporal metrics: Implementation of the Composite2Change (C2C) algorithm
on Google Earth Engine. \<p\>This algorithm is in preview and is subject
to change.

## Usage

``` r
gee_temporal_segmentation_c2c(
  collection,
  date_format = NULL,
  max_error_list = NULL,
  spikes_tolerance_list = NULL,
  spike_removal_magnitude_list = NULL,
  max_error = NULL,
  max_segments = NULL,
  infill = NULL,
  spikes_tolerance = NULL,
  spike_removal_magnitude = NULL,
  include_post_metrics = NULL,
  include_regrowth = NULL,
  interpolate_regrowth = NULL,
  use_relative_regrowth = NULL,
  negative_magnitude_only = NULL
)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- collection:

  (`ImageCollection`) Collection of images on which to run C2C.

- date_format:

  (`Integer`) The time representation to use during fitting: 0 = jDays,
  1 = fractional years, 2 = unix time in milliseconds. The start, end
  and break times for each temporal segment will be encoded this way.
  Optional. Server default: `0`.

- max_error_list:

  (`List<Float>`) List of maximum error (RMSE) values to be used for
  each band. If not provided, the maxError value will be used for all
  bands. Optional. Server default: `[]`.

- spikes_tolerance_list:

  (`List<Float>`) List of spike tolerance values to be used for each
  band. A value of 1 indicates no spike removal. If not provided, the
  spikesTolerance value will be used for all bands. Optional. Server
  default: `[]`.

- spike_removal_magnitude_list:

  (`List<Float>`) List of spike removal magnitude values to be used for
  each band. Spikes with a magnitude above this value are removed. If
  not provided, the spikeRemovalMagnitude value will be used for all
  bands. Optional. Server default: `[]`.

- max_error:

  (`Float`) Maximum allowed RMSE of the piecewise linear fit; controls
  segmentation sensitivity. Optional. Server default: `0.075`.

- max_segments:

  (`Integer`) Maximum number of segments permitted in the fitted
  tajectory. Optional. Server default: `6`.

- infill:

  (`Boolean`) Enables gap infilling within the time series to support
  stable fitting in the presence of missing values (i.e., values equal
  to 0). Optional. Server default: `true`.

- spikes_tolerance:

  (`Float`) Controls tolerance of spikes in the time series. Ranges from
  0 to 1. A value of 1 indicates no spike removal, lower values are more
  aggressive. Optional. Server default: `0.85`.

- spike_removal_magnitude:

  (`Float`) Spike removal magnitude threshold. Spikes with a magnitude
  (absolute difference from the average of neighbors) above this value
  are removed. Optional. Server default: `0.1`.

- include_post_metrics:

  (`Boolean`) Returns post-change descriptors (postMagnitude,
  postDuration, postRate). Optional. Server default: `true`.

- include_regrowth:

  (`Boolean`) Returns recovery/regrowth metrics (indexRegrowth,
  recoveryIndicator, regrowth60/80/100). Optional. Server default:
  `false`.

- interpolate_regrowth:

  (`Boolean`) Linearly interpolate the time series using the detected
  changes before calculating the regrowth metrics. Optional. Server
  default: `true`.

- use_relative_regrowth:

  (`Boolean`) Computes regrowth thresholds in relative terms to
  pre-disturbance conditions. Optional. Server default: `false`.

- negative_magnitude_only:

  (`Boolean`) Retains only breakpoints associated with negative changes
  (directional filtering). Optional. Server default: `false`.

## Value

A lazy Earth Engine object of type `Image`.

## Details

Calls the Earth Engine algorithm `TemporalSegmentation.C2c`.
