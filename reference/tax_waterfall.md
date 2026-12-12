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
