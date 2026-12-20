# Columns of a GST file

what each column of the input of
[`gst_calculator()`](https://poduval.github.io/arthacalc/reference/gst_calculator.md)
holds, for the template and its guide

## Usage

``` r
gst_template()
```

## Value

a data frame of `column`, `required` (`TRUE` or `FALSE`), `meaning` and
`example` (text; the example values make one valid row)

## Examples

``` r
gst_template()
#>         column required
#> 1           id     TRUE
#> 2       amount     TRUE
#> 3         rate     TRUE
#> 4    inclusive    FALSE
#> 5  supply_type    FALSE
#> 6 invoice_date    FALSE
#>                                                                                                          meaning
#> 1                                                                 A name for the row, such as an invoice number.
#> 2                                             The price in rupees: before GST, or with GST if inclusive is TRUE.
#> 3                           GST rate in percent, such as 18. You choose it from the HSN or SAC code of the item.
#> 4                    TRUE if the amount already includes GST, FALSE if GST is to be added. The default is FALSE.
#> 5 intra for a sale within a state (CGST and SGST), inter for a sale between states (IGST). The default is intra.
#> 6  The invoice date, written YYYY-MM-DD. A rate not in force on that date gives a warning. The default is today.
#>      example
#> 1    INV-001
#> 2      10000
#> 3         18
#> 4      FALSE
#> 5      intra
#> 6 2026-04-01
```
