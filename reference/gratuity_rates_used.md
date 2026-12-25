# Gratuity rules used by a result, with their sources

Gratuity rules used by a result, with their sources

## Usage

``` r
gratuity_rates_used(result = NULL)
```

## Arguments

- result:

  a result of
  [`gratuity_payable()`](https://poduval.github.io/arthacalc/reference/gratuity_payable.md),
  or `NULL` for every rule held

## Value

a data frame of `financial_year` (`NA` when `result` is `NULL`), `rule`,
`value`, `effective_from`, `effective_to`, `source_id`, `title`, `url`
and `label`; the rules are those in force on 1 April of each
`financial_year` in `result`

## Examples

``` r
library(arthacalc)
gratuity_rates_used(gratuity_payable(50000, years = 7))
#>   financial_year               rule   value effective_from effective_to
#> 1           2026    exemption_limit 2.0e+06     2023-04-01   2027-03-31
#> 2           2026       covered_days 1.5e+01     2023-04-01   2027-03-31
#> 3           2026 covered_month_days 2.6e+01     2023-04-01   2027-03-31
#> 4           2026  not_covered_share 5.0e-01     2023-04-01   2027-03-31
#>            source_id                                   title
#> 1 gratuity_secondary Gratuity and tax exemption (BankBazaar)
#> 2 gratuity_secondary Gratuity and tax exemption (BankBazaar)
#> 3 gratuity_secondary Gratuity and tax exemption (BankBazaar)
#> 4 gratuity_secondary Gratuity and tax exemption (BankBazaar)
#>                                                                      url
#> 1 https://www.bankbazaar.com/tax/gratuity-and-income-tax-exemptions.html
#> 2 https://www.bankbazaar.com/tax/gratuity-and-income-tax-exemptions.html
#> 3 https://www.bankbazaar.com/tax/gratuity-and-income-tax-exemptions.html
#> 4 https://www.bankbazaar.com/tax/gratuity-and-income-tax-exemptions.html
#>       label
#> 1 Secondary
#> 2 Secondary
#> 3 Secondary
#> 4 Secondary
gratuity_rates_used()
#>   financial_year               rule   value effective_from effective_to
#> 1             NA    exemption_limit 2.0e+06     2023-04-01   2027-03-31
#> 2             NA       covered_days 1.5e+01     2023-04-01   2027-03-31
#> 3             NA covered_month_days 2.6e+01     2023-04-01   2027-03-31
#> 4             NA  not_covered_share 5.0e-01     2023-04-01   2027-03-31
#>            source_id                                   title
#> 1 gratuity_secondary Gratuity and tax exemption (BankBazaar)
#> 2 gratuity_secondary Gratuity and tax exemption (BankBazaar)
#> 3 gratuity_secondary Gratuity and tax exemption (BankBazaar)
#> 4 gratuity_secondary Gratuity and tax exemption (BankBazaar)
#>                                                                      url
#> 1 https://www.bankbazaar.com/tax/gratuity-and-income-tax-exemptions.html
#> 2 https://www.bankbazaar.com/tax/gratuity-and-income-tax-exemptions.html
#> 3 https://www.bankbazaar.com/tax/gratuity-and-income-tax-exemptions.html
#> 4 https://www.bankbazaar.com/tax/gratuity-and-income-tax-exemptions.html
#>       label
#> 1 Secondary
#> 2 Secondary
#> 3 Secondary
#> 4 Secondary
```
