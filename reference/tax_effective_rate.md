# Tax as a share of income

Tax as a share of income

## Usage

``` r
tax_effective_rate(result)
```

## Arguments

- result:

  a result of
  [`tax_payable()`](https://poduval.github.io/arthacalc/reference/tax_payable.md)

## Value

one share for each row, `NA` where there is no income

## Examples

``` r
tax_effective_rate(tax_payable(c(800000, 1500000, 3000000)))
#> [1] 0.0000 0.0650 0.1586
```
