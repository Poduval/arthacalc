# Working of a tax result, step by step

Working of a tax result, step by step

## Usage

``` r
tax_breakdown(result)
```

## Arguments

- result:

  a result of
  [`tax_payable()`](https://poduval.github.io/arthacalc/reference/tax_payable.md)

## Value

a data frame with the columns `id`, `component`, `income_min`,
`income_max`, `rate` (the last three for the slabs only) and `amount` in
rupees. Deductions are the amounts actually taken off, so that income
less deductions is the taxable amount.

## Examples

``` r
tax_breakdown(tax_payable(1500000))
#>    id             component income_min income_max rate  amount
#> 1   1         annual_income         NA         NA   NA 1500000
#> 2   1    standard_deduction         NA         NA   NA   75000
#> 3   1         hra_exemption         NA         NA   NA       0
#> 4   1 investment_deductions         NA         NA   NA       0
#> 5   1        taxable_amount         NA         NA   NA 1425000
#> 6   1                  slab          0     400000 0.00       0
#> 7   1                  slab     400000     800000 0.05   20000
#> 8   1                  slab     800000    1200000 0.10   40000
#> 9   1                  slab    1200000    1600000 0.15   33750
#> 10  1                  slab    1600000    2000000 0.20       0
#> 11  1                  slab    2000000    2400000 0.25       0
#> 12  1                  slab    2400000         NA 0.30       0
#> 13  1  tax_from_income_slab         NA         NA   NA   93750
#> 14  1            rebate_87A         NA         NA   NA       0
#> 15  1             surcharge         NA         NA   NA       0
#> 16  1                  cess         NA         NA   NA    3750
#> 17  1             tax_value         NA         NA   NA   97500
#> 18  1             after_tax         NA         NA   NA 1402500
```
