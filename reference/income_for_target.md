# Income that gives a target

Inverts
[`tax_payable()`](https://poduval.github.io/arthacalc/reference/tax_payable.md):
the smallest whole rupee of income whose take-home, tax or effective tax
rate reaches the target.

## Usage

``` r
income_for_target(
  target,
  type = c("take_home", "tax", "tax_rate"),
  financial_year = 2026,
  tax_regime = "new",
  age = NULL,
  other = NULL,
  current_income = NULL
)
```

## Arguments

- target:

  the target: rupees for `"take_home"` and `"tax"`, a share between 0
  and 1 for `"tax_rate"`

- type:

  what the target is

- financial_year:

  year the financial year starts in

- tax_regime:

  `"new"` or `"old"`

- age:

  age, or `NULL` for under 60

- other:

  one row data frame of further
  [`tax_payable()`](https://poduval.github.io/arthacalc/reference/tax_payable.md)
  columns, such as deductions, kept the same at every income

- current_income:

  income to measure the gap from, or `NULL`

## Value

a one row data frame of `type`, `target`, `annual_income`, `tax_value`,
`take_home`, `effective_rate` and `gap` (income needed less
`current_income`, `NA` without it). The figures are those of
[`tax_payable()`](https://poduval.github.io/arthacalc/reference/tax_payable.md)
at that income, so take-home can exceed the target by under a rupee. An
error if no income up to 100 crore reaches it.

## Examples

``` r
# the income that leaves a take-home pay of 15 lakh
income_for_target(1500000, type = "take_home")
#>        type  target annual_income tax_value take_home effective_rate gap
#> 1 take_home 1500000       1615522  115521.4   1500001     0.07150719  NA
```
