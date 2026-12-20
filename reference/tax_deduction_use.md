# How much of each deduction limit is used

How much of each deduction limit is used

## Usage

``` r
tax_deduction_use(x)
```

## Arguments

- x:

  one row of input of
  [`tax_payable()`](https://poduval.github.io/arthacalc/reference/tax_payable.md)

## Value

the columns of
[`tax_deduction_limits()`](https://poduval.github.io/arthacalc/reference/tax_deduction_limits.md)
with `declared`, `allowed` (capped at the limit) and `share` (of the
limit used)

## Examples

``` r
person <- data.frame(
  id = 1, annual_income = 1500000, tax_regime = "old",
  declared_80C = 100000
)
tax_deduction_use(person)
#>           column section  limit declared allowed     share
#> 1   declared_NPS     NPS  50000    0e+00   0e+00 0.0000000
#> 2   declared_80C     80C 150000    1e+05   1e+05 0.6666667
#> 3   declared_80D     80D 100000    0e+00   0e+00 0.0000000
#> 4   declared_24B     24B 200000    0e+00   0e+00 0.0000000
#> 5 declared_80TTA   80TTA  10000    0e+00   0e+00 0.0000000
```
