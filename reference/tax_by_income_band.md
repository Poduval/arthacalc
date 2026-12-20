# Tax by income band

Tax by income band

## Usage

``` r
tax_by_income_band(
  result,
  breaks = c(0, 5e+05, 1e+06, 2e+06, 5e+06, 1e+07, Inf)
)
```

## Arguments

- result:

  a result of
  [`tax_payable()`](https://poduval.github.io/arthacalc/reference/tax_payable.md)

- breaks:

  band limits in rupees; each band includes its upper limit

## Value

a data frame of `band`, `taxpayers`, `annual_income`, `tax_value` and
`effective_rate`, one row per band

## Examples

``` r
tax_by_income_band(tax_payable(c(800000, 1500000, 3000000)))
#>             band taxpayers annual_income tax_value effective_rate
#> 1   up to 5 lakh         0             0         0             NA
#> 2   5 to 10 lakh         1        800000         0         0.0000
#> 3  10 to 20 lakh         1       1500000     97500         0.0650
#> 4  20 to 50 lakh         1       3000000    475800         0.1586
#> 5 50 to 100 lakh         0             0         0             NA
#> 6 above 100 lakh         0             0         0             NA
```
