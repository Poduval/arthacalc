# Tax for the years ahead

Grows the income and the deductions at the rates given and applies one
year's rules to every year ahead. Nothing is guessed: with no growth the
income and deductions stay as they are, and the rules year is always
stated.

## Usage

``` r
tax_projection(
  x,
  years_ahead = 5,
  income_growth = 0,
  investment_growth = 0,
  rules_year = max(supported_years()),
  first_year = NULL
)
```

## Arguments

- x:

  one row of input of
  [`tax_payable()`](https://poduval.github.io/arthacalc/reference/tax_payable.md)
  for the first year

- years_ahead:

  how many years after the first to include

- income_growth:

  yearly growth of income, a share such as 0.05

- investment_growth:

  yearly growth of each `declared_` deduction

- rules_year:

  the financial year whose rules apply to every year ahead, given as the
  year it starts in

- first_year:

  the first year of the plan, as the year it starts in; defaults to the
  financial year of `x`

## Value

a data frame of `year` (the financial year each row stands for),
`rules_year`, `annual_income`, `investments` (the declared deductions),
`tax_value`, `take_home`, `effective_rate` and `total_tax` (running)
