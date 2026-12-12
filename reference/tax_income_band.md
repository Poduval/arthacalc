# Income band of each income

Income band of each income

## Usage

``` r
tax_income_band(income, breaks = c(0, 5e+05, 1e+06, 2e+06, 5e+06, 1e+07, Inf))
```

## Arguments

- income:

  incomes in rupees

- breaks:

  band limits in rupees; each band includes its upper limit

## Value

a factor of the bands of
[`income_band_labels()`](https://poduval.github.io/arthacalc/reference/income_band_labels.md)
