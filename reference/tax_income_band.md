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

## Examples

``` r
tax_income_band(c(300000, 1200000, 6000000))
#> [1] up to 5 lakh   10 to 20 lakh  50 to 100 lakh
#> 6 Levels: up to 5 lakh 5 to 10 lakh 10 to 20 lakh ... above 100 lakh
```
