# The same pay under each year's rules

Holds an entry's income and deductions fixed and applies each year's
rules to them. Given the tax actually paid in each year, it splits each
year's change from the one before into the part due to the rules (the
change for the same pay) and the part due to pay.

## Usage

``` r
tax_by_year_sensitivity(x, years = supported_years(), actual = NULL)
```

## Arguments

- x:

  one row of input of
  [`tax_payable()`](https://poduval.github.io/arthacalc/reference/tax_payable.md)

- years:

  financial years, each given as the year it starts in

- actual:

  optional data frame of `financial_year` and `tax_value`, the tax
  actually paid

## Value

a data frame of `financial_year`, `tax_same_pay`, `effective_rate`,
`tax_new` and `tax_old` (both regimes), `better_regime`,
`break_even_deduction`, `change_rules` (from the previous year, `NA` for
the first) and, with `actual`, `tax_actual`, `change_total` and
`change_pay`
