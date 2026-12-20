# Things worth noticing in a set of invoices

Things worth noticing in a set of invoices

## Usage

``` r
gst_insights(result, largest = 10)
```

## Arguments

- result:

  a result of
  [`gst_calculator()`](https://poduval.github.io/arthacalc/reference/gst_calculator.md)

- largest:

  how many of the largest invoices to pick out

## Value

a data frame with one row for each insight: `insight`, `sentence`,
`count`, `amount` (their total with GST, rupees) and `rows`, a list
column of the row numbers of `result`

## Examples

``` r
bills <- gst_calculator(c(10000, 1000), rate = c(18, 5))
gst_insights(bills)
#>             insight                                                  sentence
#> 1 rate_not_in_force 0 invoices use a rate that was not in force on their date
#> 2  largest_invoices                               2 largest invoices by total
#>   count amount rows
#> 1     0      0     
#> 2     2  12850 1, 2
```
