# Creates a Maximum Entropy classifier

Creates a Maximum Entropy classifier. Maxent is used to model species
distribution probabilities using environmental data for locations of
known presence and for a large number of 'background' locations. For
more information and to cite, see:
https://biodiversityinformatics.amnh.org/open_source/maxent/ and the
reference publication: Phillips, et. al., 2004 A maximum entropy
approach to species distribution modeling, Proceedings of the
Twenty-First International Conference on Machine Learning. The output is
a single band named 'probability', containing the modeled probability,
and an additional band named 'clamp' when the 'writeClampGrid' argument
is true.

## Usage

``` r
gee_classifier_amnh_maxent(
  categorical_names = NULL,
  output_format = NULL,
  auto_feature = NULL,
  linear = NULL,
  quadratic = NULL,
  product = NULL,
  threshold = NULL,
  hinge = NULL,
  hinge_threshold = NULL,
  l2lq_threshold = NULL,
  lq2lqpt_threshold = NULL,
  add_samples_to_background = NULL,
  add_all_samples_to_background = NULL,
  beta_multiplier = NULL,
  beta_hinge = NULL,
  beta_lqp = NULL,
  beta_categorical = NULL,
  beta_threshold = NULL,
  extrapolate = NULL,
  do_clamp = NULL,
  write_clamp_grid = NULL,
  random_test_points = NULL,
  seed = NULL
)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- categorical_names:

  (`List<String>`) A list of the names of the categorical inputs. Any
  inputs not listed in this argument are considered to be continuous.
  Optional.

- output_format:

  (`String`) Representation of probabilities in output. Optional. Server
  default: `"cloglog"`.

- auto_feature:

  (`Boolean`) Automatically select which feature classes to use, based
  on number of training samples. Optional. Server default: `true`.

- linear:

  (`Boolean`) Allow linear features to be used. Ignored when autofeature
  is true. Optional. Server default: `true`.

- quadratic:

  (`Boolean`) Allow quadratic features to be used. Ignored when
  autofeature is true. Optional. Server default: `true`.

- product:

  (`Boolean`) Allow product features to be used. Ignored when
  autofeature is true. Optional. Server default: `true`.

- threshold:

  (`Boolean`) Allow threshold features to be used. Ignored when
  autofeature is true. Optional. Server default: `false`.

- hinge:

  (`Boolean`) Allow hinge features to be used. Ignored when autofeature
  is true. Optional. Server default: `true`.

- hinge_threshold:

  (`Integer`) Number of samples at which hinge features start being
  used. Ignored when autofeature is false. Optional. Server default:
  `15`.

- l2lq_threshold:

  (`Integer`) Number of samples at which quadratic features start being
  used. Ignored when autofeature is false. Optional. Server default:
  `10`.

- lq2lqpt_threshold:

  (`Integer`) Number of samples at which product and threshold features
  start being used. Ignored when autofeature is false. Optional. Server
  default: `80`.

- add_samples_to_background:

  (`Boolean`) Add to the background any sample which has a combination
  of environmental values that isn't already present in the background.
  Optional. Server default: `true`.

- add_all_samples_to_background:

  (`Boolean`) Add all samples to the background, even if they have
  combinations of environmental values that are already present in the
  background. Optional. Server default: `false`.

- beta_multiplier:

  (`Float`) Regularization multiplier. Multiply all automatic
  regularization parameters by this number. A higher number gives a more
  spread-out distribution. Optional. Server default: `1`.

- beta_hinge:

  (`Float`) Regularization parameter to be applied to all hinge
  features; negative value enables automatic setting. Optional. Server
  default: `-1`.

- beta_lqp:

  (`Float`) Regularization parameter to be applied to all linear,
  quadratic and product features; negative value enables automatic
  setting. Optional. Server default: `-1`.

- beta_categorical:

  (`Float`) Regularization parameter to be applied to all categorical
  features; negative value enables automatic setting. Optional. Server
  default: `-1`.

- beta_threshold:

  (`Float`) Regularization parameter to be applied to all threshold
  features; negative value enables automatic setting. Optional. Server
  default: `-1`.

- extrapolate:

  (`Boolean`) Extrapolate. Predict to regions of environmental space
  outside the limits encountered during training. Optional. Server
  default: `true`.

- do_clamp:

  (`Boolean`) Apply clamping to output. Optional. Server default:
  `true`.

- write_clamp_grid:

  (`Boolean`) Adds a band to the output ('clamp') showing the spatial
  distribution of clamping. At each point, the value is the absolute
  difference between prediction values with and without clamping.
  Optional. Server default: `true`.

- random_test_points:

  (`Integer`) Random test percentage. The percentage of training points
  to hold aside as test points, used to compute Area Under the Curve
  (AUC), omission, etc. Optional. Server default: `0`.

- seed:

  (`Long`) A seed used when generating random numbers. Optional. Server
  default: `0`.

## Value

A lazy Earth Engine object of type `Classifier`.

## Details

Calls the Earth Engine algorithm `Classifier.amnhMaxent`.
