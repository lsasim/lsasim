# Generate replicates of a dataset using Jackknife

Generate replicates of a dataset using Jackknife

## Usage

``` r
jackknife(data, weight_cols = "none", drop = TRUE)
```

## Arguments

- data:

  dataset

- weight_cols:

  vector of weight columns

- drop:

  if `TRUE`, the observation that will not be part of the subsample is
  dropped from the dataset. Otherwise, it stays in the dataset but a new
  weight column is created to differentiate the selected observations

## Value

a list containing all the Jackknife replicates of `data`

## See also

[`brr()`](https://lsasim.github.io/lsasim/reference/brr.md)

## Examples

``` r
x <- data.frame(
  number = 1:5,
  letter = LETTERS[1:5],
  stringsAsFactors = FALSE
)
jackknife(x)
#> $R1
#>   number letter
#> 2      2      B
#> 3      3      C
#> 4      4      D
#> 5      5      E
#> 
#> $R2
#>   number letter
#> 1      1      A
#> 3      3      C
#> 4      4      D
#> 5      5      E
#> 
#> $R3
#>   number letter
#> 1      1      A
#> 2      2      B
#> 4      4      D
#> 5      5      E
#> 
#> $R4
#>   number letter
#> 1      1      A
#> 2      2      B
#> 3      3      C
#> 5      5      E
#> 
#> $R5
#>   number letter
#> 1      1      A
#> 2      2      B
#> 3      3      C
#> 4      4      D
#> 
jackknife(x, drop = FALSE)
#> $R1
#>   number letter replicate_weight
#> 1      1      A                0
#> 2      2      B                1
#> 3      3      C                1
#> 4      4      D                1
#> 5      5      E                1
#> 
#> $R2
#>   number letter replicate_weight
#> 1      1      A                1
#> 2      2      B                0
#> 3      3      C                1
#> 4      4      D                1
#> 5      5      E                1
#> 
#> $R3
#>   number letter replicate_weight
#> 1      1      A                1
#> 2      2      B                1
#> 3      3      C                0
#> 4      4      D                1
#> 5      5      E                1
#> 
#> $R4
#>   number letter replicate_weight
#> 1      1      A                1
#> 2      2      B                1
#> 3      3      C                1
#> 4      4      D                0
#> 5      5      E                1
#> 
#> $R5
#>   number letter replicate_weight
#> 1      1      A                1
#> 2      2      B                1
#> 3      3      C                1
#> 4      4      D                1
#> 5      5      E                0
#> 
```
