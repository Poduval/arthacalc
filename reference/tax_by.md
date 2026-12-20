# Tax totals by regime or surcharge band

Tax totals by regime or surcharge band

## Usage

``` r
tax_by(result, by = c("regime", "surcharge_band"))
```

## Arguments

- result:

  a result of
  [`tax_payable()`](https://poduval.github.io/arthacalc/reference/tax_payable.md)

- by:

  `"regime"` or `"surcharge_band"` (the surcharge rate of
  [`tax_surcharge_band()`](https://poduval.github.io/arthacalc/reference/tax_surcharge_band.md))

## Value

a data frame of the group (named `by`), `taxpayers`, `annual_income`,
`tax_value` and `effective_rate`, in order of the group; rows with no
tax figure are left out

## Examples

``` r
result <- tax_payable(data.frame(
  id = 1:3,
  annual_income = c(800000, 1500000, 6000000),
  tax_regime = c("new", "old", "new")
))
tax_by(result)
#>   regime taxpayers annual_income tax_value effective_rate
#> 1    new         2       6800000   1552980      0.2283794
#> 2    old         1       1500000    257400      0.1716000
tax_by(result, by = "surcharge_band")
#>   surcharge_band taxpayers annual_income tax_value effective_rate
#> 1            0.0         2       2300000    257400       0.111913
#> 2            0.1         1       6000000   1552980       0.258830
```
