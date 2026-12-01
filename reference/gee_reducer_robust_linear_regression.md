# Creates a reducer that computes a robust least squares regression with numX independent variables...

Creates a reducer that computes a robust least squares regression with
numX independent variables and numY dependent variables, using
iteratively reweighted least squares with the Talwar cost function. A
point is considered an outlier if the RMS of residuals is greater than
beta. Each input tuple will have values for the independent variables
followed by the dependent variables. The first output is a coefficients
array with dimensions (numX, numY); each column contains the
coefficients for the corresponding dependent variable. The second is a
vector of the root mean square of the residuals of each dependent
variable. Both outputs are null if the system is underdetermined, e.g.,
the number of inputs is less than numX.

## Usage

``` r
gee_reducer_robust_linear_regression(num_x, num_y = NULL, beta = NULL)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- num_x:

  (`Integer`) The number of input dimensions.

- num_y:

  (`Integer`) The number of output dimensions. Optional. Server default:
  `1`.

- beta:

  (`Float`) Residual error outlier margin. If null, a default value will
  be computed. Optional.

## Value

A lazy Earth Engine object of type `Reducer`.

## Details

Calls the Earth Engine algorithm `Reducer.robustLinearRegression`.
