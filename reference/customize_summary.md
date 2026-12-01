# Customize Summary

Adds standard deviations and removes quantiles from a
[`summary()`](https://rdrr.io/r/base/summary.html) output

## Usage

``` r
customize_summary(df_summary, df, numeric_cols, factor_cols, digits = 3)
```

## Arguments

- df_summary:

  dataframe containing summary statistics

- df:

  original data frame

- numeric_cols:

  indices of the numeric columns

- factor_cols:

  indices of the factor columns

- digits:

  controls the number of digits in the output

## See also

[`summary()`](https://rdrr.io/r/base/summary.html)
[`summary.lsasimcluster()`](https://lsasim.github.io/lsasim/reference/summary.lsasimcluster.md)
