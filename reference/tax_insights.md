# Things worth noticing in a set of taxpayers

Things worth noticing in a set of taxpayers

## Usage

``` r
tax_insights(x, margin = 50000)
```

## Arguments

- x:

  input of
  [`tax_payable()`](https://poduval.github.io/arthacalc/reference/tax_payable.md)
  as a data frame

- margin:

  how close to a rebate or surcharge limit counts as near, in rupees of
  taxable income

## Value

a data frame with one row for each insight: `insight`, `sentence`,
`count`, `amount` (rupees, `NA` where there is none) and `rows`, a list
column of the row numbers of `x`

## Examples

``` r
tax_insights(tax_payable(c(800000, 1500000, 3000000)))
#>             insight                                        sentence count
#> 1    cheaper_regime        0 would pay less tax in the other regime     0
#> 2 unused_deductions 0 pay tax and have deduction limits left unused     0
#> 3    near_threshold      0 are close to a rebate or surcharge limit     0
#>   amount rows
#> 1      0     
#> 2      0     
#> 3     NA     
```
