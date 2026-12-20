# GST totals by one grouping

GST totals by one grouping

## Usage

``` r
gst_by(result, by = c("rate", "month", "supply_type"))
```

## Arguments

- result:

  a result of
  [`gst_calculator()`](https://poduval.github.io/arthacalc/reference/gst_calculator.md)

- by:

  `"rate"`, `"month"` (of the invoice, as `"YYYY-MM"`) or
  `"supply_type"`

## Value

a data frame with the grouping column and the columns of
[`gst_indicators()`](https://poduval.github.io/arthacalc/reference/gst_indicators.md),
in order of the group

## Examples

``` r
bills <- gst_calculator(c(10000, 1000), rate = c(18, 5))
gst_by(bills)
#>   rate invoices taxable_value cgst sgst igst gst_value total average_rate
#> 1    5        1          1000   25   25    0        50  1050            5
#> 2   18        1         10000  900  900    0      1800 11800           18
gst_by(bills, by = "supply_type")
#>   supply_type invoices taxable_value cgst sgst igst gst_value total
#> 1       intra        2         11000  925  925    0      1850 12850
#>   average_rate
#> 1     16.81818
```
