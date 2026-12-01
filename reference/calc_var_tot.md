# Calculate the total variance

Calculate the total variance

## Usage

``` r
calc_var_tot(M, N, n_tilde, s2_within, s2_between)
```

## Arguments

- M:

  total sample size

- N:

  number of classes j

- n_tilde:

  function of the variance of n_N, M and N. See documentation and code
  of `lsasim:::summary.lsasimcluster` for details

- s2_within:

  Within-class variance

- s2_between:

  Between-class variance

## References

Snijders, T. A. B., & Bosker, R. J. (1999). Multilevel Analysis. Sage
Publications.

## See also

[`anova.lsasimcluster()`](https://lsasim.github.io/lsasim/reference/anova.lsasimcluster.md)
