# Prints welcome message on package load

Prints welcome message with package version on load

## Usage

``` r
.onAttach(libname, pkgname)
```

## Arguments

- libname:

  no idea, but will break devtools::document() if removed

- pkgname:

  name of the package

## Details

package user.

## Note

This function was adapted from the lavaan package, so credit for it goes
to lavaan's creator, Yves Rosseel

## References

Yves Rosseel (2012). lavaan: An R Package for Structural Equation
Modeling. Journal of Statistical Software, 48(2), 1-36. URL
http://www.jstatsoft.org/v48/i02/.
