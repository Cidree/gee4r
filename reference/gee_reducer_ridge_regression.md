# Creates a reducer that computes a ridge regression with numX independent variables (not including...

Creates a reducer that computes a ridge regression with numX independent
variables (not including constant) followed by numY dependent variables.
Ridge regression is a form of Tikhonov regularization which shrinks the
regression coefficients by imposing a penalty on their size. With this
implementation of ridge regression there is NO NEED to include a
constant value for bias. The first output is a coefficients array with
dimensions (numX + 1, numY); each column contains the coefficients for
the corresponding dependent variable plus the intercept for the
dependent variable in the last column. Additional outputs are a vector
of the root mean square of the residuals of each dependent variable and
a vector of p-values for each dependent variable. Outputs are null if
the system is underdetermined, e.g., the number of inputs is less than
numX + 1.

## Usage

``` r
gee_reducer_ridge_regression(num_x, num_y = NULL, lambda = NULL)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- num_x:

  (`Integer`) the number of independent variables being regressed.

- num_y:

  (`Integer`) the number of dependent variables. Optional. Server
  default: `1`.

- lambda:

  (`Float`) Regularization parameter. Optional. Server default: `0.1`.

## Value

A lazy Earth Engine object of type `Reducer`.

## Details

Calls the Earth Engine algorithm `Reducer.ridgeRegression`.
