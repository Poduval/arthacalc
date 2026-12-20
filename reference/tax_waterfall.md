# Bars of a waterfall from income to take-home

Bars of a waterfall from income to take-home

## Usage

``` r
tax_waterfall(result)
```

## Arguments

- result:

  one row of a result of
  [`tax_payable()`](https://poduval.github.io/arthacalc/reference/tax_payable.md)

## Value

a data frame of `step`, `base` (where the bar starts) and `amount` (its
height); deductions of nothing are left out

## Examples

``` r
tax_waterfall(tax_payable(1500000))
#>                 step    base  amount
#> 1             Income       0 1500000
#> 2 Standard deduction 1425000   75000
#> 3     Taxable income       0 1425000
#> 4                Tax 1402500   97500
#> 5          Take-home       0 1402500
```
