# Deductions open to an old regime taxpayer

Deductions open to an old regime taxpayer

## Usage

``` r
tax_deduction_limits(financial_year = 2026, age = NULL)
```

## Arguments

- financial_year:

  year the financial year starts in

- age:

  age, or `NULL` for under 60: 80TTA is for those under 60 and 80TTB for
  those 60 and over

## Value

a data frame of `column` (of
[`tax_payable()`](https://poduval.github.io/arthacalc/reference/tax_payable.md)),
`section` and `limit`

## Examples

``` r
tax_deduction_limits()
#>           column section  limit
#> 1   declared_NPS     NPS  50000
#> 2   declared_80C     80C 150000
#> 3   declared_80D     80D 100000
#> 4   declared_24B     24B 200000
#> 5 declared_80TTA   80TTA  10000
```
