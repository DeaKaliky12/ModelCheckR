
<!-- README.md is generated from README.Rmd. Please edit that file -->

# ModelCheckR

<!-- badges: start -->
<!-- badges: end -->

## Overview

**ModelCheckR** is an R package designed to assist users in evaluating
the assumptions of linear regression models. The package provides a
collection of diagnostic functions that assess key regression
assumptions, including residual normality, multicollinearity,
heteroscedasticity, and influential observations.

Unlike packages that rely on existing diagnostic libraries,
**ModelCheckR** manually implements several statistical procedures such
as the Variance Inflation Factor (VIF) and the Breusch–Pagan test,
allowing users to better understand the underlying statistical concepts.

This package was developed as part of a Statistical Computing course
project.

------------------------------------------------------------------------

## Features

ModelCheckR currently provides the following features:

- Residual normality assessment using the Shapiro–Wilk test.
- Manual computation of Variance Inflation Factor (VIF).
- Manual implementation of the Breusch–Pagan heteroscedasticity test.
- Detection of influential observations using Cook’s Distance.
- Comprehensive diagnostic summary for linear regression models.

------------------------------------------------------------------------

## Installation

The development version of **ModelCheckR** can be installed from GitHub.

``` r
# Install devtools if necessary
install.packages("devtools")

# Install ModelCheckR
devtools::install_github("YOUR_GITHUB_USERNAME/ModelCheckR")
```

Replace `YOUR_GITHUB_USERNAME` with your GitHub username after the
repository has been published.

------------------------------------------------------------------------

## Example

Load the package and fit a linear regression model.

``` r
library(ModelCheckR)

fit <- lm(mpg ~ wt + hp + disp, data = mtcars)
```

### Normality Test

``` r
normality_check(fit)
```

### Multicollinearity Check

``` r
multicol_check(fit)
```

### Heteroscedasticity Test

``` r
hetero_check(fit)
```

### Influential Observation Detection

``` r
outlier_check(fit)
```

### Overall Model Diagnostics

``` r
model_diagnostics(fit)
```

------------------------------------------------------------------------

## Available Functions

| Function              | Description                                             |
|-----------------------|---------------------------------------------------------|
| `normality_check()`   | Performs the Shapiro–Wilk test for residual normality.  |
| `multicol_check()`    | Computes Variance Inflation Factor (VIF) manually.      |
| `hetero_check()`      | Performs the Breusch–Pagan test manually.               |
| `outlier_check()`     | Detects influential observations using Cook’s Distance. |
| `model_diagnostics()` | Provides a summary of regression diagnostic results.    |

------------------------------------------------------------------------

## Statistical Methods

The package implements several statistical methods commonly used in
regression diagnostics:

- **Shapiro–Wilk Test** for assessing residual normality.
- **Variance Inflation Factor (VIF)** for detecting multicollinearity
  among predictors.
- **Breusch–Pagan Test** for detecting heteroscedasticity.
- **Cook’s Distance** for identifying influential observations.

These methods help users verify whether a linear regression model
satisfies important assumptions before interpreting the model.

------------------------------------------------------------------------

## Authors

**Dea Kaliky**  
Department of Statistics

**Nailul Muna**  
Department of Statistics

------------------------------------------------------------------------

## License

This project is licensed under the MIT License.
