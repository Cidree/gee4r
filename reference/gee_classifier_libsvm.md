# Creates an empty Support Vector Machine classifier

Creates an empty Support Vector Machine classifier.

## Usage

``` r
gee_classifier_libsvm(
  decision_procedure = NULL,
  svm_type = NULL,
  kernel_type = NULL,
  shrinking = NULL,
  degree = NULL,
  gamma = NULL,
  coef0 = NULL,
  cost = NULL,
  nu = NULL,
  termination_epsilon = NULL,
  loss_epsilon = NULL,
  one_class = NULL
)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- decision_procedure:

  (`String`) The decision procedure to use for classification. Either
  'Voting' or 'Margin'. Not used for regression. Optional. Server
  default: `"Voting"`.

- svm_type:

  (`String`) The SVM type. One of \`C_SVC\`, \`NU_SVC\`, \`ONE_CLASS\`,
  \`EPSILON_SVR\`, or \`NU_SVR\`. Optional. Server default: `"C_SVC"`.

- kernel_type:

  (`String`) The kernel type. One of LINEAR (u' \* v), POLY ((gamma \*
  u' \* v + coef0)^degree), RBF (exp(-gamma \* \|u-v\|^2)), or SIGMOID
  (tanh(gamma \* u' \* v + coef0)). Optional. Server default:
  `"LINEAR"`.

- shrinking:

  (`Boolean`) Whether to use shrinking heuristics. Optional. Server
  default: `true`.

- degree:

  (`Integer`) The degree of polynomial. Valid for POLY kernels.
  Optional.

- gamma:

  (`Float`) The gamma value in the kernel function. Defaults to the
  reciprocal of the number of features. Valid for POLY, RBF, and SIGMOID
  kernels. Optional.

- coef0:

  (`Float`) The coef0 value in the kernel function. Defaults to 0. Valid
  for POLY and SIGMOID kernels. Optional.

- cost:

  (`Float`) The cost (C) parameter. Defaults to 1. Only valid for C-SVC,
  epsilon-SVR, and nu-SVR. Optional.

- nu:

  (`Float`) The nu parameter. Defaults to 0.5. Only valid for nu-SVC,
  one-class SVM, and nu-SVR. Optional.

- termination_epsilon:

  (`Float`) The termination criterion tolerance (e). Defaults to 0.001.
  Only valid for epsilon-SVR. Optional.

- loss_epsilon:

  (`Float`) The epsilon in the loss function (p). Defaults to 0.1. Only
  valid for epsilon-SVR. Optional.

- one_class:

  (`Integer`) The class of the training data on which to train in a
  one-class SVM. Defaults to 0. Only valid for one-class SVM. Possible
  values are 0 and 1. The classifier output is binary (0/1) and will
  match this class value for the data determined to be in the class.
  Optional.

## Value

A lazy Earth Engine object of type `Classifier`.

## Details

Calls the Earth Engine algorithm `Classifier.libsvm`.
