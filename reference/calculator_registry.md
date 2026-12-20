# Describe the calculators

A machine readable list of every calculator: its title, group, search
words, the function to call, and the inputs and output columns a form
needs. The same list serves an app, a web service or a test, so a new
calculator is described once.

Each entry has `id`, `title`, `group`, `description`, `keywords` (more
words to search by), `fn` (the exported function) and `call` (how it is
typed in R). Every input is a list with `type` (`"number"`, `"select"`,
`"radio"`, `"checkbox"` or `"date"`), `label`, `default` (`"today"` for
a date that starts as today, `NA` for none), `choices` (a named vector
for `"select"` and `"radio"`), `help`, `numeric` (`TRUE` where the
choices are numbers) and `show`. `show` is `NULL` for an input that
always applies, or a list of `input` and one of `equals`, `not_equals`
or `greater_than`, which says when it applies. `limit_column` marks a
tax deduction input that applies only where
[`tax_deduction_limits()`](https://poduval.github.io/arthacalc/reference/tax_deduction_limits.md)
lists the column for the year and age. Entries with a plain form also
have `outputs` (a list of `column`, `label` and `format`, which is one
of `"rupees"`, `"percent"`, `"percent_points"`, `"capitalise"` or
`"text"`) and a `note`. Income tax and GST have `inputs` for the columns
of their data frame.

## Usage

``` r
calculator_registry()
```

## Value

a list named by calculator `id`

## Examples

``` r
reg <- calculator_registry()
names(reg)
#>  [1] "tax"            "regimes"        "gst"            "hra"           
#>  [5] "gratuity"       "house_property" "late_filing"    "loan"          
#>  [9] "interest"       "lumpsum"        "sip"            "cagr"          
reg$sip$inputs$rate$label
#> [1] "Assumed yearly return (%)"
```
