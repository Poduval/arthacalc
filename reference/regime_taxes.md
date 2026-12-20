# The same taxpayers under both regimes

the two runs of
[`tax_payable()`](https://poduval.github.io/arthacalc/reference/tax_payable.md)
that
[`compare_regimes()`](https://poduval.github.io/arthacalc/reference/compare_regimes.md)
and the tax insights need, without the break-even search that only the
first wants

## Usage

``` r
regime_taxes(x)
```

## Arguments

- x:

  input of
  [`tax_payable()`](https://poduval.github.io/arthacalc/reference/tax_payable.md);
  any `tax_regime` column is not used

## Value

a list of `new` and `old`, each the result of
[`tax_payable()`](https://poduval.github.io/arthacalc/reference/tax_payable.md)
