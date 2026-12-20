# Highest slab rate reached

Highest slab rate reached

## Usage

``` r
tax_top_slab_rate(result)
```

## Arguments

- result:

  one row of a result of
  [`tax_payable()`](https://poduval.github.io/arthacalc/reference/tax_payable.md)

## Value

the rate of the highest slab holding any income, 0 if there is none

## Examples

``` r
tax_top_slab_rate(tax_payable(c(800000, 3000000)))
#> [1] 0.3
```
