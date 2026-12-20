# Surcharge band of each taxpayer

Surcharge band of each taxpayer

## Usage

``` r
tax_surcharge_band(result)
```

## Arguments

- result:

  a result of
  [`tax_payable()`](https://poduval.github.io/arthacalc/reference/tax_payable.md)

## Value

the surcharge rate of the band, 0 below the first, `NA` where the
taxable amount is missing

## Examples

``` r
tax_surcharge_band(tax_payable(c(1500000, 6000000)))
#> [1] 0.0 0.1
```
