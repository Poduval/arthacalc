# House property rules used by a result, with their sources

House property rules used by a result, with their sources

## Usage

``` r
house_property_rates_used(result = NULL)
```

## Arguments

- result:

  a result of
  [`house_property_income()`](https://poduval.github.io/arthacalc/reference/house_property_income.md),
  or `NULL` for every rule held

## Value

a data frame of `financial_year` (`NA` when `result` is `NULL`),
`regime`, `rule`, `value`, `effective_from`, `effective_to`,
`source_id`, `title`, `url` and `label`; the rules are those in force on
1 April of each `financial_year` and `tax_regime` in `result`

## Examples

``` r
library(arthacalc)
house_property_rates_used(house_property_income(360000, tax_regime = "old"))
#>   financial_year regime                         rule value effective_from
#> 1           2026    old     standard_deduction_share 3e-01     2023-04-01
#> 2           2026    old self_occupied_interest_limit 2e+05     2023-04-01
#> 3           2026    old           loss_set_off_limit 2e+05     2023-04-01
#> 4           2026    old                carry_forward 1e+00     2023-04-01
#>   effective_to                   source_id
#> 1   2027-03-31 itd_houseproperty_secondary
#> 2   2027-03-31                  itd_ay2627
#> 3   2027-03-31                  itd_ay2627
#> 4   2027-03-31                  itd_ay2627
#>                                                               title
#> 1 House property rules (search summary of ICICI Bank and tax pages)
#> 2                                  Salaried individuals, AY 2026-27
#> 3                                  Salaried individuals, AY 2026-27
#> 4                                  Salaried individuals, AY 2026-27
#>                                                                             url
#> 1           https://icicibank.com/knowledge-base/tax/income-from-house-property
#> 2 https://www.incometax.gov.in/iec/foportal/help/individual/return-applicable-1
#> 3 https://www.incometax.gov.in/iec/foportal/help/individual/return-applicable-1
#> 4 https://www.incometax.gov.in/iec/foportal/help/individual/return-applicable-1
#>       label
#> 1 Secondary
#> 2  Official
#> 3  Official
#> 4  Official
house_property_rates_used()
#>   financial_year regime                         rule value effective_from
#> 1             NA    new     standard_deduction_share 3e-01     2023-04-01
#> 2             NA    new self_occupied_interest_limit 0e+00     2023-04-01
#> 3             NA    new           loss_set_off_limit 0e+00     2023-04-01
#> 4             NA    new                carry_forward 0e+00     2023-04-01
#> 5             NA    old     standard_deduction_share 3e-01     2023-04-01
#> 6             NA    old self_occupied_interest_limit 2e+05     2023-04-01
#> 7             NA    old           loss_set_off_limit 2e+05     2023-04-01
#> 8             NA    old                carry_forward 1e+00     2023-04-01
#>   effective_to                   source_id
#> 1   2027-03-31 itd_houseproperty_secondary
#> 2   2027-03-31                  itd_ay2627
#> 3   2027-03-31                  itd_ay2627
#> 4   2027-03-31                  itd_ay2627
#> 5   2027-03-31 itd_houseproperty_secondary
#> 6   2027-03-31                  itd_ay2627
#> 7   2027-03-31                  itd_ay2627
#> 8   2027-03-31                  itd_ay2627
#>                                                               title
#> 1 House property rules (search summary of ICICI Bank and tax pages)
#> 2                                  Salaried individuals, AY 2026-27
#> 3                                  Salaried individuals, AY 2026-27
#> 4                                  Salaried individuals, AY 2026-27
#> 5 House property rules (search summary of ICICI Bank and tax pages)
#> 6                                  Salaried individuals, AY 2026-27
#> 7                                  Salaried individuals, AY 2026-27
#> 8                                  Salaried individuals, AY 2026-27
#>                                                                             url
#> 1           https://icicibank.com/knowledge-base/tax/income-from-house-property
#> 2 https://www.incometax.gov.in/iec/foportal/help/individual/return-applicable-1
#> 3 https://www.incometax.gov.in/iec/foportal/help/individual/return-applicable-1
#> 4 https://www.incometax.gov.in/iec/foportal/help/individual/return-applicable-1
#> 5           https://icicibank.com/knowledge-base/tax/income-from-house-property
#> 6 https://www.incometax.gov.in/iec/foportal/help/individual/return-applicable-1
#> 7 https://www.incometax.gov.in/iec/foportal/help/individual/return-applicable-1
#> 8 https://www.incometax.gov.in/iec/foportal/help/individual/return-applicable-1
#>       label
#> 1 Secondary
#> 2  Official
#> 3  Official
#> 4  Official
#> 5 Secondary
#> 6  Official
#> 7  Official
#> 8  Official
```
