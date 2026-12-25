# Late filing rules used by a result, with their sources

Late filing rules used by a result, with their sources

## Usage

``` r
late_filing_rates_used(result = NULL)
```

## Arguments

- result:

  a result of
  [`late_filing_cost()`](https://poduval.github.io/arthacalc/reference/late_filing_cost.md),
  or `NULL` for every rule held

## Value

a data frame of `due_date` (`NA` when `result` is `NULL`), `rule`,
`value`, `effective_from`, `effective_to`, `source_id`, `title`, `url`
and `label`; the rules are those in force on each `due_date` in `result`

## Examples

``` r
library(arthacalc)
late_filing_rates_used(late_filing_cost(1200000, tax_unpaid = 20000,
  filing_date = "2026-09-15", financial_year = 2025))
#>     due_date               rule   value effective_from effective_to
#> 1 2026-07-31                fee 5.0e+03     2023-04-01   2028-03-31
#> 2 2026-07-31   fee_small_income 1.0e+03     2023-04-01   2028-03-31
#> 3 2026-07-31 small_income_limit 5.0e+05     2023-04-01   2028-03-31
#> 4 2026-07-31      no_fee_income 2.5e+05     2023-04-01   2028-03-31
#> 5 2026-07-31 interest_per_month 1.0e-02     2023-04-01   2028-03-31
#>           source_id                            title
#> 1      itd_itr1_faq      ITR-1 FAQ (late filing fee)
#> 2 indiafilings_fees Interest and fees (IndiaFilings)
#> 3 indiafilings_fees Interest and fees (IndiaFilings)
#> 4 indiafilings_fees Interest and fees (IndiaFilings)
#> 5 indiafilings_fees Interest and fees (IndiaFilings)
#>                                                                                    url
#> 1 https://www.incometax.gov.in/iec/foportal/help/all-topics/e-filing-services/ITR1-FAQ
#> 2                         https://www.indiafilings.com/income-tax/interest-fee-penalty
#> 3                         https://www.indiafilings.com/income-tax/interest-fee-penalty
#> 4                         https://www.indiafilings.com/income-tax/interest-fee-penalty
#> 5                         https://www.indiafilings.com/income-tax/interest-fee-penalty
#>       label
#> 1  Official
#> 2 Secondary
#> 3 Secondary
#> 4 Secondary
#> 5 Secondary
late_filing_rates_used()
#>   due_date               rule   value effective_from effective_to
#> 1     <NA>                fee 5.0e+03     2023-04-01   2028-03-31
#> 2     <NA>   fee_small_income 1.0e+03     2023-04-01   2028-03-31
#> 3     <NA> small_income_limit 5.0e+05     2023-04-01   2028-03-31
#> 4     <NA>      no_fee_income 2.5e+05     2023-04-01   2028-03-31
#> 5     <NA> interest_per_month 1.0e-02     2023-04-01   2028-03-31
#>           source_id                            title
#> 1      itd_itr1_faq      ITR-1 FAQ (late filing fee)
#> 2 indiafilings_fees Interest and fees (IndiaFilings)
#> 3 indiafilings_fees Interest and fees (IndiaFilings)
#> 4 indiafilings_fees Interest and fees (IndiaFilings)
#> 5 indiafilings_fees Interest and fees (IndiaFilings)
#>                                                                                    url
#> 1 https://www.incometax.gov.in/iec/foportal/help/all-topics/e-filing-services/ITR1-FAQ
#> 2                         https://www.indiafilings.com/income-tax/interest-fee-penalty
#> 3                         https://www.indiafilings.com/income-tax/interest-fee-penalty
#> 4                         https://www.indiafilings.com/income-tax/interest-fee-penalty
#> 5                         https://www.indiafilings.com/income-tax/interest-fee-penalty
#>       label
#> 1  Official
#> 2 Secondary
#> 3 Secondary
#> 4 Secondary
#> 5 Secondary
```
