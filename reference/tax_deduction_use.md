# How much of each deduction limit is used

How much of each deduction limit is used

## Usage

``` r
tax_deduction_use(x)
```

## Arguments

- x:

  one row of input of
  [`tax_payable()`](https://poduval.github.io/arthacalc/reference/tax_payable.md)

## Value

the columns of
[`tax_deduction_limits()`](https://poduval.github.io/arthacalc/reference/tax_deduction_limits.md)
with `declared`, `allowed` (capped at the limit) and `share` (of the
limit used)
