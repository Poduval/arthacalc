# Tax over a range of incomes

Tax over a range of incomes

## Usage

``` r
tax_curve(
  annual_income,
  financial_year = 2026,
  tax_regime = "new",
  points = 101,
  age = NULL,
  other = NULL
)
```

## Arguments

- annual_income:

  the income to place on the curve

- financial_year:

  year the financial year starts in

- tax_regime:

  `"new"` or `"old"`

- points:

  number of evenly spaced incomes

- age:

  age of the taxpayer, or `NULL` for under 60

- other:

  one row data frame of further
  [`tax_payable()`](https://poduval.github.io/arthacalc/reference/tax_payable.md)
  columns, such as deductions, kept the same at every income

## Value

a data frame of `annual_income`, `tax_value`, `effective_rate` and
`marginal_rate` (the tax on each further rupee up to the next point),
from 0 to twice the income given (at least 20 lakh), including that
income

## Examples

``` r
head(tax_curve(1500000, points = 5))
#>   annual_income tax_value effective_rate marginal_rate
#> 1             0         0             NA        0.0000
#> 2        750000         0      0.0000000        0.1300
#> 3       1500000     97500      0.0650000        0.2080
#> 4       2250000    253500      0.1126667        0.2964
#> 5       3000000    475800      0.1586000        0.2964
```
