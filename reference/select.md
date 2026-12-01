# Transform regular vector into selection vector

Attaches a "select" class to a vector

## Usage

``` r
select(...)
```

## Arguments

- ...:

  parameters to be passed to [`c()`](https://rdrr.io/r/base/c.html)

## Value

same as `x`, but with a class attribute that classifies `x` as "select"

## Note

This function was created to be used instead of
[`c()`](https://rdrr.io/r/base/c.html) in the `n` argument of
`cluster_gen`.
