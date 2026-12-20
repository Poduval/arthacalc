# Headline figures of a tax result

Headline figures of a tax result

## Usage

``` r
tax_indicators(result)
```

## Arguments

- result:

  a result of
  [`tax_payable()`](https://poduval.github.io/arthacalc/reference/tax_payable.md)

## Value

a one row data frame of `taxpayers`, `missing` (no income, and left out
of the rest), `annual_income`, `tax_value`, `average_tax`, `median_tax`,
`effective_rate` and `share_zero_tax`

## Examples

``` r
tax_indicators(tax_payable(c(800000, 1500000, 3000000)))
#>   taxpayers missing annual_income tax_value average_tax median_tax
#> 1         3       0       5300000    573300      191100      97500
#>   effective_rate share_zero_tax
#> 1      0.1081698      0.3333333
```
