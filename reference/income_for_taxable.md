# Income at which a taxable amount is reached

Income at which a taxable amount is reached

## Usage

``` r
income_for_taxable(amount, base)
```

## Arguments

- amount:

  taxable amount in rupees

- base:

  one row of input of
  [`tax_payable()`](https://poduval.github.io/arthacalc/reference/tax_payable.md),
  other than its income

## Value

the smallest whole rupee of income whose taxable amount is at least
`amount`
