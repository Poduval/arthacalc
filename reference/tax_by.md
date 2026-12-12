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
