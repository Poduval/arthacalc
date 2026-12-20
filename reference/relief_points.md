# Incomes where the tax changes character

The income at which the 87A rebate ends, at which each surcharge band
starts, and at which the old and new regimes cost the same, for the
deductions given.

## Usage

``` r
relief_points(
  financial_year = 2026,
  tax_regime = "new",
  age = NULL,
  other = NULL,
  income = NULL
)
```

## Arguments

- financial_year:

  year the financial year starts in

- tax_regime:

  `"new"` or `"old"`, for the rebate and surcharge points

- age:

  age, or `NULL` for under 60

- other:

  one row data frame of further
  [`tax_payable()`](https://poduval.github.io/arthacalc/reference/tax_payable.md)
  columns, such as deductions, kept the same at every income

- income:

  the income to measure the distance from, or `NULL`

## Value

a data frame of `point` (a sentence), `kind` (`"rebate"`, `"surcharge"`
or `"regime"`), `income` and `distance` (the point less `income`, `NA`
without it), in order of income. A point that does not exist for the
year and regime is left out.

## Examples

``` r
relief_points()
#>                     point      kind   income distance
#> 1     The 87A rebate ends    rebate  1345589       NA
#> 2 Surcharge of 10% starts surcharge  5075001       NA
#> 3 Surcharge of 15% starts surcharge 10075001       NA
#> 4 Surcharge of 25% starts surcharge 20075001       NA
```
