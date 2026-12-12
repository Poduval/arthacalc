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
