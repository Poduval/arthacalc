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

## Examples

``` r
tax_by_year_sensitivity(data.frame(id = 1, annual_income = 1500000))
#>   financial_year tax_same_pay effective_rate tax_new tax_old better_regime
#> 1           2023       145600     0.09706667  145600  257400           new
#> 2           2024       130000     0.08666667  130000  257400           new
#> 3           2025        97500     0.06500000   97500  257400           new
#> 4           2026        97500     0.06500000   97500  257400           new
#>   break_even_deduction change_rules
#> 1               358334           NA
#> 2               408334       -15600
#> 3               543750       -32500
#> 4               543750            0
```
