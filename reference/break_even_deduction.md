# Deductions at which the old regime matches a tax

found by halving the range, as old regime tax never rises when
deductions rise

## Usage

``` r
break_even_deduction(income, financial_year, target, age)
```

## Arguments

- income:

  annual incomes

- financial_year:

  financial years, one for each `income`

- target:

  tax to match, one for each `income`

- age:

  ages, one for each `income`

## Value

the smallest whole rupee of deductions, `NA` where `income` is missing

## Examples

``` r
# deductions at which the old regime tax falls to the new regime tax
break_even_deduction(1500000, financial_year = 2026, target = 97500, age = 30)
#> [1] 543750
```
