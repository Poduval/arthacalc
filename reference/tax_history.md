# One entry run across years, each with that year's rules

One entry run across years, each with that year's rules

## Usage

``` r
tax_history(x, years = supported_years())
```

## Arguments

- x:

  one row of input of
  [`tax_payable()`](https://poduval.github.io/arthacalc/reference/tax_payable.md):
  `annual_income` and optionally `tax_regime`, `age` and the `declared_`
  columns

- years:

  financial years, each given as the year it starts in

## Value

a data frame of `financial_year`, `annual_income`, `taxable_amount`,
`tax_value`, `effective_rate` and `take_home` (income less tax), one row
for each year
