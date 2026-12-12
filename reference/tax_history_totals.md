# Tax totals by year and source

Tax totals by year and source

## Usage

``` r
tax_history_totals(history, by = c("financial_year", "source"))
```

## Arguments

- history:

  a data frame of entries with `financial_year`, `annual_income`,
  `tax_value` and, to group by it, `source`

- by:

  `"financial_year"` or both `"financial_year"` and `"source"`

## Value

a data frame of the grouping columns, `entries`, `annual_income`,
`tax_value`, `take_home` and `effective_rate` (tax as a share of income,
`NA` where there is no income), in order of year and source
