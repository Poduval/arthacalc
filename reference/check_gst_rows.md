# Check GST input row by row

finds every row that
[`gst_calculator()`](https://poduval.github.io/arthacalc/reference/gst_calculator.md)
would reject, so that the others can still be worked out. Numbers and
`TRUE`/`FALSE` held as text, as in an uploaded file, are converted in
the rows returned. A rate not in force is not an error.

## Usage

``` r
check_gst_rows(x)
```

## Arguments

- x:

  input of
  [`gst_calculator()`](https://poduval.github.io/arthacalc/reference/gst_calculator.md)
  as a data frame

## Value

a list of `good`, the rows without errors, and `errors`, a data frame
with the columns `row` (`NA` for a missing column), `column` and
`reason`

## Examples

``` r
check_gst_rows(data.frame(id = 1, amount = 100, rate = 18))
#> $good
#>   id amount rate
#> 1  1    100   18
#> 
#> $errors
#> [1] row    column reason
#> <0 rows> (or 0-length row.names)
#> 
```
