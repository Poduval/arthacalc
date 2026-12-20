# Headline figures of a GST result

Headline figures of a GST result

## Usage

``` r
gst_indicators(result)
```

## Arguments

- result:

  a result of
  [`gst_calculator()`](https://poduval.github.io/arthacalc/reference/gst_calculator.md)

## Value

a one row data frame of `invoices`, `taxable_value`, `cgst`, `sgst`,
`igst`, `gst_value`, `total` and `average_rate` (GST as a percentage of
the taxable value)

## Examples

``` r
bills <- gst_calculator(c(10000, 1000), rate = c(18, 5))
gst_indicators(bills)
#>   invoices taxable_value cgst sgst igst gst_value total average_rate
#> 1        2         11000  925  925    0      1850 12850     16.81818
```
