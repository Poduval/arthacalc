# HRA rules used by a result, with their sources

HRA rules used by a result, with their sources

## Usage

``` r
hra_rates_used(result = NULL)
```

## Arguments

- result:

  a result of
  [`hra_exemption()`](https://poduval.github.io/arthacalc/reference/hra_exemption.md),
  or `NULL` for every rule held

## Value

a data frame of `financial_year` (`NA` when `result` is `NULL`), `rule`,
`value`, `effective_from`, `effective_to`, `source_id`, `title`, `url`
and `label`; the rules are those in force on 1 April of each
`financial_year` in `result`

## Examples

``` r
library(arthacalc)
hra_rates_used(hra_exemption(600000, 300000, 360000, "Pune"))
#>    financial_year                   rule value effective_from effective_to
#> 1            2026       rent_over_salary   0.1     2023-04-01   2027-03-31
#> 2            2026     salary_share_other   0.4     2023-04-01   2027-03-31
#> 3            2026     salary_share_delhi   0.5     2023-04-01   2027-03-31
#> 4            2026    salary_share_mumbai   0.5     2023-04-01   2027-03-31
#> 5            2026   salary_share_kolkata   0.5     2023-04-01   2027-03-31
#> 6            2026   salary_share_chennai   0.5     2023-04-01   2027-03-31
#> 7            2026 salary_share_bengaluru   0.5     2026-04-01   2027-03-31
#> 8            2026 salary_share_hyderabad   0.5     2026-04-01   2027-03-31
#> 9            2026      salary_share_pune   0.5     2026-04-01   2027-03-31
#> 10           2026 salary_share_ahmedabad   0.5     2026-04-01   2027-03-31
#>           source_id                                               title
#> 1       taxguru_hra          HRA exemption and the 50% cities (TaxGuru)
#> 2       taxguru_hra          HRA exemption and the 50% cities (TaxGuru)
#> 3       taxguru_hra          HRA exemption and the 50% cities (TaxGuru)
#> 4       taxguru_hra          HRA exemption and the 50% cities (TaxGuru)
#> 5       taxguru_hra          HRA exemption and the 50% cities (TaxGuru)
#> 6       taxguru_hra          HRA exemption and the 50% cities (TaxGuru)
#> 7  upstox_rules2026 Income-tax Rules 2026 notified: HRA cities (Upstox)
#> 8  upstox_rules2026 Income-tax Rules 2026 notified: HRA cities (Upstox)
#> 9  upstox_rules2026 Income-tax Rules 2026 notified: HRA cities (Upstox)
#> 10 upstox_rules2026 Income-tax Rules 2026 notified: HRA cities (Upstox)
#>                                                                                                                                                            url
#> 1                                                       https://taxguru.in/income-tax/hra-exemption-8-cities-qualify-50-percent-exemption-practical-guide.html
#> 2                                                       https://taxguru.in/income-tax/hra-exemption-8-cities-qualify-50-percent-exemption-practical-guide.html
#> 3                                                       https://taxguru.in/income-tax/hra-exemption-8-cities-qualify-50-percent-exemption-practical-guide.html
#> 4                                                       https://taxguru.in/income-tax/hra-exemption-8-cities-qualify-50-percent-exemption-practical-guide.html
#> 5                                                       https://taxguru.in/income-tax/hra-exemption-8-cities-qualify-50-percent-exemption-practical-guide.html
#> 6                                                       https://taxguru.in/income-tax/hra-exemption-8-cities-qualify-50-percent-exemption-practical-guide.html
#> 7  https://upstox.com/news/personal-finance/tax/final-income-tax-rules-2026-notified-hra-to-new-vs-old-regime-what-salaried-employees-must-know/article-191015
#> 8  https://upstox.com/news/personal-finance/tax/final-income-tax-rules-2026-notified-hra-to-new-vs-old-regime-what-salaried-employees-must-know/article-191015
#> 9  https://upstox.com/news/personal-finance/tax/final-income-tax-rules-2026-notified-hra-to-new-vs-old-regime-what-salaried-employees-must-know/article-191015
#> 10 https://upstox.com/news/personal-finance/tax/final-income-tax-rules-2026-notified-hra-to-new-vs-old-regime-what-salaried-employees-must-know/article-191015
#>        label
#> 1  Secondary
#> 2  Secondary
#> 3  Secondary
#> 4  Secondary
#> 5  Secondary
#> 6  Secondary
#> 7  Secondary
#> 8  Secondary
#> 9  Secondary
#> 10 Secondary
hra_rates_used()
#>    financial_year                   rule value effective_from effective_to
#> 1              NA       rent_over_salary   0.1     2023-04-01   2027-03-31
#> 2              NA     salary_share_other   0.4     2023-04-01   2027-03-31
#> 3              NA     salary_share_delhi   0.5     2023-04-01   2027-03-31
#> 4              NA    salary_share_mumbai   0.5     2023-04-01   2027-03-31
#> 5              NA   salary_share_kolkata   0.5     2023-04-01   2027-03-31
#> 6              NA   salary_share_chennai   0.5     2023-04-01   2027-03-31
#> 7              NA salary_share_bengaluru   0.5     2026-04-01   2027-03-31
#> 8              NA salary_share_hyderabad   0.5     2026-04-01   2027-03-31
#> 9              NA      salary_share_pune   0.5     2026-04-01   2027-03-31
#> 10             NA salary_share_ahmedabad   0.5     2026-04-01   2027-03-31
#>           source_id                                               title
#> 1       taxguru_hra          HRA exemption and the 50% cities (TaxGuru)
#> 2       taxguru_hra          HRA exemption and the 50% cities (TaxGuru)
#> 3       taxguru_hra          HRA exemption and the 50% cities (TaxGuru)
#> 4       taxguru_hra          HRA exemption and the 50% cities (TaxGuru)
#> 5       taxguru_hra          HRA exemption and the 50% cities (TaxGuru)
#> 6       taxguru_hra          HRA exemption and the 50% cities (TaxGuru)
#> 7  upstox_rules2026 Income-tax Rules 2026 notified: HRA cities (Upstox)
#> 8  upstox_rules2026 Income-tax Rules 2026 notified: HRA cities (Upstox)
#> 9  upstox_rules2026 Income-tax Rules 2026 notified: HRA cities (Upstox)
#> 10 upstox_rules2026 Income-tax Rules 2026 notified: HRA cities (Upstox)
#>                                                                                                                                                            url
#> 1                                                       https://taxguru.in/income-tax/hra-exemption-8-cities-qualify-50-percent-exemption-practical-guide.html
#> 2                                                       https://taxguru.in/income-tax/hra-exemption-8-cities-qualify-50-percent-exemption-practical-guide.html
#> 3                                                       https://taxguru.in/income-tax/hra-exemption-8-cities-qualify-50-percent-exemption-practical-guide.html
#> 4                                                       https://taxguru.in/income-tax/hra-exemption-8-cities-qualify-50-percent-exemption-practical-guide.html
#> 5                                                       https://taxguru.in/income-tax/hra-exemption-8-cities-qualify-50-percent-exemption-practical-guide.html
#> 6                                                       https://taxguru.in/income-tax/hra-exemption-8-cities-qualify-50-percent-exemption-practical-guide.html
#> 7  https://upstox.com/news/personal-finance/tax/final-income-tax-rules-2026-notified-hra-to-new-vs-old-regime-what-salaried-employees-must-know/article-191015
#> 8  https://upstox.com/news/personal-finance/tax/final-income-tax-rules-2026-notified-hra-to-new-vs-old-regime-what-salaried-employees-must-know/article-191015
#> 9  https://upstox.com/news/personal-finance/tax/final-income-tax-rules-2026-notified-hra-to-new-vs-old-regime-what-salaried-employees-must-know/article-191015
#> 10 https://upstox.com/news/personal-finance/tax/final-income-tax-rules-2026-notified-hra-to-new-vs-old-regime-what-salaried-employees-must-know/article-191015
#>        label
#> 1  Secondary
#> 2  Secondary
#> 3  Secondary
#> 4  Secondary
#> 5  Secondary
#> 6  Secondary
#> 7  Secondary
#> 8  Secondary
#> 9  Secondary
#> 10 Secondary
```
