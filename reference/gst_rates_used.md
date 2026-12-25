# GST rates used by a result, with their sources

GST rates used by a result, with their sources

## Usage

``` r
gst_rates_used(result = NULL)
```

## Arguments

- result:

  a result of
  [`gst_calculator()`](https://poduval.github.io/arthacalc/reference/gst_calculator.md),
  or `NULL` for every rate held

## Value

a data frame of `rate`, `note`, `effective_from`, `effective_to`,
`source_id`, `title`, `url` and `label`. With a result there is one row
for each `invoice_date` and `rate`, also giving `in_force`; the other
columns are `NA` for a rate that was not in force.

## Examples

``` r
bills <- gst_calculator(c(10000, 1000), rate = c(18, 5))
gst_rates_used(bills)
#>   invoice_date rate in_force          note effective_from effective_to
#> 1   2026-12-25   18     TRUE standard rate     2017-07-01         <NA>
#> 2   2026-12-25    5     TRUE    merit rate     2017-07-01         <NA>
#>        source_id                                            title
#> 1 gst_council_56 56th GST Council press release, 3 September 2025
#> 2 gst_council_56 56th GST Council press release, 3 September 2025
#>                                                                                                  url
#> 1 https://gstcouncil.gov.in/sites/default/files/2025-09/press_release_press_information_bureau_0.pdf
#> 2 https://gstcouncil.gov.in/sites/default/files/2025-09/press_release_press_information_bureau_0.pdf
#>      label
#> 1 Official
#> 2 Official
```
