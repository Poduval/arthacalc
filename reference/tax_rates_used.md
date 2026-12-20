# Rules used by a tax result, with their sources

Rules used by a tax result, with their sources

## Usage

``` r
tax_rates_used(result = NULL, age = NULL)
```

## Arguments

- result:

  a result of
  [`tax_payable()`](https://poduval.github.io/arthacalc/reference/tax_payable.md)
  or
  [`compare_regimes()`](https://poduval.github.io/arthacalc/reference/compare_regimes.md)
  (both regimes), or `NULL` for every rule held

- age:

  ages, one for each row of `result` or one for all, where `result` has
  no `age` column, as with
  [`compare_regimes()`](https://poduval.github.io/arthacalc/reference/compare_regimes.md)

## Value

a data frame with the columns `financial_year` (`NA` when `result` is
`NULL`), `regime`, `age_from` (0, or the age from which senior citizen
slabs apply), `rule` (`slab`, `surcharge` or a rule of `tax_limits`),
`income_min`, `income_max`, `value`, `effective_from`, `effective_to`,
`source_id`, `title`, `url` and `label`

## Examples

``` r
tax_rates_used(tax_payable(1500000))
#>    financial_year regime age_from                         rule income_min
#> 1            2026    new        0                         slab    0.0e+00
#> 2            2026    new        0                         slab    4.0e+05
#> 3            2026    new        0                         slab    8.0e+05
#> 4            2026    new        0                         slab    1.2e+06
#> 5            2026    new        0                         slab    1.6e+06
#> 6            2026    new        0                         slab    2.0e+06
#> 7            2026    new        0                         slab    2.4e+06
#> 8            2026    new        0                    surcharge    5.0e+06
#> 9            2026    new        0                    surcharge    1.0e+07
#> 10           2026    new        0                    surcharge    2.0e+07
#> 11           2026    new        0           standard_deduction         NA
#> 12           2026    new        0               rebate_87a_max         NA
#> 13           2026    new        0      rebate_87a_income_limit         NA
#> 14           2026    new        0   rebate_87a_marginal_relief         NA
#> 15           2026    new        0                    cess_rate         NA
#> 16           2026    new        0      employer_nps_rate_other         NA
#> 17           2026    new        0 employer_nps_rate_government         NA
#>    income_max   value effective_from effective_to             source_id
#> 1      400000 0.0e+00     2026-04-01   2027-03-31     upstox_budget2026
#> 2      800000 5.0e-02     2026-04-01   2027-03-31     upstox_budget2026
#> 3     1200000 1.0e-01     2026-04-01   2027-03-31     upstox_budget2026
#> 4     1600000 1.5e-01     2026-04-01   2027-03-31     upstox_budget2026
#> 5     2000000 2.0e-01     2026-04-01   2027-03-31     upstox_budget2026
#> 6     2400000 2.5e-01     2026-04-01   2027-03-31     upstox_budget2026
#> 7          NA 3.0e-01     2026-04-01   2027-03-31     upstox_budget2026
#> 8          NA 1.0e-01     2026-04-01   2027-03-31              unlisted
#> 9          NA 1.5e-01     2026-04-01   2027-03-31              unlisted
#> 10         NA 2.5e-01     2026-04-01   2027-03-31              unlisted
#> 11         NA 7.5e+04     2024-04-01   2027-03-31      cleartax_apr2024
#> 12         NA 6.0e+04     2026-04-01   2027-03-31     upstox_budget2026
#> 13         NA 1.2e+06     2026-04-01   2027-03-31     upstox_budget2026
#> 14         NA 1.0e+00     2024-04-01   2027-03-31       cleartax_115bac
#> 15         NA 4.0e-02     2023-04-01   2027-03-31       itd_computation
#> 16         NA 1.4e-01     2026-04-01   2027-03-31 businesstoday_nps2026
#> 17         NA 1.4e-01     2026-04-01   2027-03-31 businesstoday_nps2026
#>                                                title
#> 1              Budget 2026: slabs unchanged (Upstox)
#> 2              Budget 2026: slabs unchanged (Upstox)
#> 3              Budget 2026: slabs unchanged (Upstox)
#> 4              Budget 2026: slabs unchanged (Upstox)
#> 5              Budget 2026: slabs unchanged (Upstox)
#> 6              Budget 2026: slabs unchanged (Upstox)
#> 7              Budget 2026: slabs unchanged (Upstox)
#> 8                 No source recorded for this period
#> 9                 No source recorded for this period
#> 10                No source recorded for this period
#> 11                Changes from April 2024 (ClearTax)
#> 12             Budget 2026: slabs unchanged (Upstox)
#> 13             Budget 2026: slabs unchanged (Upstox)
#> 14               Section 115BAC explained (ClearTax)
#> 15                Computation of tax for individuals
#> 16 Employer NPS in tax year 2026-27 (Business Today)
#> 17 Employer NPS in tax year 2026-27 (Business Today)
#>                                                                                                                                                                          url
#> 1            https://upstox.com/news/personal-finance/tax/budget-2026-no-change-in-income-tax-slab-this-year-here-are-the-details-of-new-and-old-tax-regimes/article-188679/
#> 2            https://upstox.com/news/personal-finance/tax/budget-2026-no-change-in-income-tax-slab-this-year-here-are-the-details-of-new-and-old-tax-regimes/article-188679/
#> 3            https://upstox.com/news/personal-finance/tax/budget-2026-no-change-in-income-tax-slab-this-year-here-are-the-details-of-new-and-old-tax-regimes/article-188679/
#> 4            https://upstox.com/news/personal-finance/tax/budget-2026-no-change-in-income-tax-slab-this-year-here-are-the-details-of-new-and-old-tax-regimes/article-188679/
#> 5            https://upstox.com/news/personal-finance/tax/budget-2026-no-change-in-income-tax-slab-this-year-here-are-the-details-of-new-and-old-tax-regimes/article-188679/
#> 6            https://upstox.com/news/personal-finance/tax/budget-2026-no-change-in-income-tax-slab-this-year-here-are-the-details-of-new-and-old-tax-regimes/article-188679/
#> 7            https://upstox.com/news/personal-finance/tax/budget-2026-no-change-in-income-tax-slab-this-year-here-are-the-details-of-new-and-old-tax-regimes/article-188679/
#> 8                                                                                                                                                                       <NA>
#> 9                                                                                                                                                                       <NA>
#> 10                                                                                                                                                                      <NA>
#> 11                                                                                                                  https://cleartax.in/s/income-tax-changes-from-april-2024
#> 12           https://upstox.com/news/personal-finance/tax/budget-2026-no-change-in-income-tax-slab-this-year-here-are-the-details-of-new-and-old-tax-regimes/article-188679/
#> 13           https://upstox.com/news/personal-finance/tax/budget-2026-no-change-in-income-tax-slab-this-year-here-are-the-details-of-new-and-old-tax-regimes/article-188679/
#> 14                                                                                                     https://cleartax.in/s/section-115bac-features-new-tax-regime-benefits
#> 15                                                                                                   https://www.incometaxindia.gov.in/w/computation-of-tax-for-individual-1
#> 16 https://businesstoday.in/personal-finance/retirement-planning/story/how-employer-contributions-to-nps-can-push-effective-tax-free-income-to-rs13-5-lakh-536714-2026-06-13
#> 17 https://businesstoday.in/personal-finance/retirement-planning/story/how-employer-contributions-to-nps-can-push-effective-tax-free-income-to-rs13-5-lakh-536714-2026-06-13
#>         label
#> 1   Secondary
#> 2   Secondary
#> 3   Secondary
#> 4   Secondary
#> 5   Secondary
#> 6   Secondary
#> 7   Secondary
#> 8  Unverified
#> 9  Unverified
#> 10 Unverified
#> 11  Secondary
#> 12  Secondary
#> 13  Secondary
#> 14  Secondary
#> 15   Official
#> 16  Secondary
#> 17  Secondary
tax_rates_used(age = 65)
#>     financial_year regime age_from                         rule income_min
#> 1               NA    new        0                         slab    0.0e+00
#> 2               NA    new        0                         slab    3.0e+05
#> 3               NA    new        0                         slab    6.0e+05
#> 4               NA    new        0                         slab    9.0e+05
#> 5               NA    new        0                         slab    1.2e+06
#> 6               NA    new        0                         slab    1.5e+06
#> 7               NA    new        0                         slab    0.0e+00
#> 8               NA    new        0                         slab    3.0e+05
#> 9               NA    new        0                         slab    7.0e+05
#> 10              NA    new        0                         slab    1.0e+06
#> 11              NA    new        0                         slab    1.2e+06
#> 12              NA    new        0                         slab    1.5e+06
#> 13              NA    new        0                         slab    0.0e+00
#> 14              NA    new        0                         slab    4.0e+05
#> 15              NA    new        0                         slab    8.0e+05
#> 16              NA    new        0                         slab    1.2e+06
#> 17              NA    new        0                         slab    1.6e+06
#> 18              NA    new        0                         slab    2.0e+06
#> 19              NA    new        0                         slab    2.4e+06
#> 20              NA    new        0                         slab    0.0e+00
#> 21              NA    new        0                         slab    4.0e+05
#> 22              NA    new        0                         slab    8.0e+05
#> 23              NA    new        0                         slab    1.2e+06
#> 24              NA    new        0                         slab    1.6e+06
#> 25              NA    new        0                         slab    2.0e+06
#> 26              NA    new        0                         slab    2.4e+06
#> 27              NA    old        0                         slab    0.0e+00
#> 28              NA    old        0                         slab    2.5e+05
#> 29              NA    old        0                         slab    5.0e+05
#> 30              NA    old        0                         slab    1.0e+06
#> 31              NA    old        0                         slab    0.0e+00
#> 32              NA    old        0                         slab    2.5e+05
#> 33              NA    old        0                         slab    5.0e+05
#> 34              NA    old        0                         slab    1.0e+06
#> 35              NA    old        0                         slab    0.0e+00
#> 36              NA    old        0                         slab    2.5e+05
#> 37              NA    old        0                         slab    5.0e+05
#> 38              NA    old        0                         slab    1.0e+06
#> 39              NA    old        0                         slab    0.0e+00
#> 40              NA    old        0                         slab    2.5e+05
#> 41              NA    old        0                         slab    5.0e+05
#> 42              NA    old        0                         slab    1.0e+06
#> 43              NA    new        0                    surcharge    5.0e+06
#> 44              NA    new        0                    surcharge    5.0e+06
#> 45              NA    new        0                    surcharge    1.0e+07
#> 46              NA    new        0                    surcharge    1.0e+07
#> 47              NA    new        0                    surcharge    2.0e+07
#> 48              NA    new        0                    surcharge    2.0e+07
#> 49              NA    new        0                    surcharge    5.0e+06
#> 50              NA    new        0                    surcharge    1.0e+07
#> 51              NA    new        0                    surcharge    2.0e+07
#> 52              NA    new        0                    surcharge    5.0e+06
#> 53              NA    new        0                    surcharge    1.0e+07
#> 54              NA    new        0                    surcharge    2.0e+07
#> 55              NA    old        0                    surcharge    5.0e+06
#> 56              NA    old        0                    surcharge    5.0e+06
#> 57              NA    old        0                    surcharge    1.0e+07
#> 58              NA    old        0                    surcharge    1.0e+07
#> 59              NA    old        0                    surcharge    2.0e+07
#> 60              NA    old        0                    surcharge    2.0e+07
#> 61              NA    old        0                    surcharge    5.0e+07
#> 62              NA    old        0                    surcharge    5.0e+07
#> 63              NA    old        0                    surcharge    5.0e+06
#> 64              NA    old        0                    surcharge    1.0e+07
#> 65              NA    old        0                    surcharge    2.0e+07
#> 66              NA    old        0                    surcharge    5.0e+07
#> 67              NA    old        0                    surcharge    5.0e+06
#> 68              NA    old        0                    surcharge    1.0e+07
#> 69              NA    old        0                    surcharge    2.0e+07
#> 70              NA    old        0                    surcharge    5.0e+07
#> 71              NA    new        0           standard_deduction         NA
#> 72              NA    new        0           standard_deduction         NA
#> 73              NA    old        0           standard_deduction         NA
#> 74              NA    new        0               rebate_87a_max         NA
#> 75              NA    new        0               rebate_87a_max         NA
#> 76              NA    new        0               rebate_87a_max         NA
#> 77              NA    new        0      rebate_87a_income_limit         NA
#> 78              NA    new        0      rebate_87a_income_limit         NA
#> 79              NA    new        0      rebate_87a_income_limit         NA
#> 80              NA    new        0      rebate_87a_income_limit         NA
#> 81              NA    new        0   rebate_87a_marginal_relief         NA
#> 82              NA    new        0   rebate_87a_marginal_relief         NA
#> 83              NA    old        0               rebate_87a_max         NA
#> 84              NA    old        0               rebate_87a_max         NA
#> 85              NA    old        0               rebate_87a_max         NA
#> 86              NA    old        0               rebate_87a_max         NA
#> 87              NA    old        0      rebate_87a_income_limit         NA
#> 88              NA    old        0      rebate_87a_income_limit         NA
#> 89              NA    old        0      rebate_87a_income_limit         NA
#> 90              NA    old        0      rebate_87a_income_limit         NA
#> 91              NA    old        0   rebate_87a_marginal_relief         NA
#> 92              NA    new        0                    cess_rate         NA
#> 93              NA    old        0                    cess_rate         NA
#> 94              NA    old        0                deduction_NPS         NA
#> 95              NA    old        0                deduction_NPS         NA
#> 96              NA    old        0                deduction_NPS         NA
#> 97              NA    old        0                deduction_NPS         NA
#> 98              NA    old        0                deduction_80C         NA
#> 99              NA    old        0                deduction_80C         NA
#> 100             NA    old        0                deduction_80C         NA
#> 101             NA    old        0                deduction_80C         NA
#> 102             NA    old        0                deduction_80D         NA
#> 103             NA    old        0                deduction_80D         NA
#> 104             NA    old        0                deduction_80D         NA
#> 105             NA    old        0                deduction_80D         NA
#> 106             NA    old        0                deduction_24B         NA
#> 107             NA    old        0                deduction_24B         NA
#> 108             NA    old        0                deduction_24B         NA
#> 109             NA    old        0                deduction_24B         NA
#> 110             NA    old        0              deduction_80TTA         NA
#> 111             NA    old        0              deduction_80TTA         NA
#> 112             NA    old        0              deduction_80TTA         NA
#> 113             NA    new        0      employer_nps_rate_other         NA
#> 114             NA    new        0      employer_nps_rate_other         NA
#> 115             NA    new        0      employer_nps_rate_other         NA
#> 116             NA    new        0      employer_nps_rate_other         NA
#> 117             NA    new        0 employer_nps_rate_government         NA
#> 118             NA    new        0 employer_nps_rate_government         NA
#> 119             NA    new        0 employer_nps_rate_government         NA
#> 120             NA    new        0 employer_nps_rate_government         NA
#> 121             NA    old        0      employer_nps_rate_other         NA
#> 122             NA    old        0      employer_nps_rate_other         NA
#> 123             NA    old        0      employer_nps_rate_other         NA
#> 124             NA    old        0      employer_nps_rate_other         NA
#> 125             NA    old        0 employer_nps_rate_government         NA
#> 126             NA    old        0 employer_nps_rate_government         NA
#> 127             NA    old        0 employer_nps_rate_government         NA
#> 128             NA    old        0 employer_nps_rate_government         NA
#> 129             NA    old        0              deduction_80TTB         NA
#> 130             NA    old        0              deduction_80TTB         NA
#> 131             NA    old        0              deduction_80TTB         NA
#> 132             NA    old        0              deduction_80TTB         NA
#> 133             NA    old       60                         slab    0.0e+00
#> 134             NA    old       60                         slab    3.0e+05
#> 135             NA    old       60                         slab    5.0e+05
#> 136             NA    old       60                         slab    1.0e+06
#> 137             NA    old       80                         slab    0.0e+00
#> 138             NA    old       80                         slab    5.0e+05
#> 139             NA    old       80                         slab    1.0e+06
#> 140             NA    old       60                         slab    0.0e+00
#> 141             NA    old       60                         slab    3.0e+05
#> 142             NA    old       60                         slab    5.0e+05
#> 143             NA    old       60                         slab    1.0e+06
#> 144             NA    old       80                         slab    0.0e+00
#> 145             NA    old       80                         slab    5.0e+05
#> 146             NA    old       80                         slab    1.0e+06
#> 147             NA    old       60                         slab    0.0e+00
#> 148             NA    old       60                         slab    3.0e+05
#> 149             NA    old       60                         slab    5.0e+05
#> 150             NA    old       60                         slab    1.0e+06
#> 151             NA    old       80                         slab    0.0e+00
#> 152             NA    old       80                         slab    5.0e+05
#> 153             NA    old       80                         slab    1.0e+06
#> 154             NA    old       60                         slab    0.0e+00
#> 155             NA    old       60                         slab    3.0e+05
#> 156             NA    old       60                         slab    5.0e+05
#> 157             NA    old       60                         slab    1.0e+06
#> 158             NA    old       80                         slab    0.0e+00
#> 159             NA    old       80                         slab    5.0e+05
#> 160             NA    old       80                         slab    1.0e+06
#>     income_max    value effective_from effective_to             source_id
#> 1       300000 0.00e+00     2023-04-01   2024-03-31           memo_fb2023
#> 2       600000 5.00e-02     2023-04-01   2024-03-31           memo_fb2023
#> 3       900000 1.00e-01     2023-04-01   2024-03-31           memo_fb2023
#> 4      1200000 1.50e-01     2023-04-01   2024-03-31           memo_fb2023
#> 5      1500000 2.00e-01     2023-04-01   2024-03-31           memo_fb2023
#> 6           NA 3.00e-01     2023-04-01   2024-03-31           memo_fb2023
#> 7       300000 0.00e+00     2024-04-01   2025-03-31            itd_ay2526
#> 8       700000 5.00e-02     2024-04-01   2025-03-31            itd_ay2526
#> 9      1000000 1.00e-01     2024-04-01   2025-03-31            itd_ay2526
#> 10     1200000 1.50e-01     2024-04-01   2025-03-31            itd_ay2526
#> 11     1500000 2.00e-01     2024-04-01   2025-03-31            itd_ay2526
#> 12          NA 3.00e-01     2024-04-01   2025-03-31            itd_ay2526
#> 13      400000 0.00e+00     2025-04-01   2026-03-31            itd_ay2627
#> 14      800000 5.00e-02     2025-04-01   2026-03-31            itd_ay2627
#> 15     1200000 1.00e-01     2025-04-01   2026-03-31            itd_ay2627
#> 16     1600000 1.50e-01     2025-04-01   2026-03-31            itd_ay2627
#> 17     2000000 2.00e-01     2025-04-01   2026-03-31            itd_ay2627
#> 18     2400000 2.50e-01     2025-04-01   2026-03-31            itd_ay2627
#> 19          NA 3.00e-01     2025-04-01   2026-03-31            itd_ay2627
#> 20      400000 0.00e+00     2026-04-01   2027-03-31     upstox_budget2026
#> 21      800000 5.00e-02     2026-04-01   2027-03-31     upstox_budget2026
#> 22     1200000 1.00e-01     2026-04-01   2027-03-31     upstox_budget2026
#> 23     1600000 1.50e-01     2026-04-01   2027-03-31     upstox_budget2026
#> 24     2000000 2.00e-01     2026-04-01   2027-03-31     upstox_budget2026
#> 25     2400000 2.50e-01     2026-04-01   2027-03-31     upstox_budget2026
#> 26          NA 3.00e-01     2026-04-01   2027-03-31     upstox_budget2026
#> 27      250000 0.00e+00     2023-04-01   2024-03-31           memo_fb2023
#> 28      500000 5.00e-02     2023-04-01   2024-03-31           memo_fb2023
#> 29     1000000 2.00e-01     2023-04-01   2024-03-31           memo_fb2023
#> 30          NA 3.00e-01     2023-04-01   2024-03-31           memo_fb2023
#> 31      250000 0.00e+00     2024-04-01   2025-03-31            itd_ay2526
#> 32      500000 5.00e-02     2024-04-01   2025-03-31            itd_ay2526
#> 33     1000000 2.00e-01     2024-04-01   2025-03-31            itd_ay2526
#> 34          NA 3.00e-01     2024-04-01   2025-03-31            itd_ay2526
#> 35      250000 0.00e+00     2025-04-01   2026-03-31            itd_ay2627
#> 36      500000 5.00e-02     2025-04-01   2026-03-31            itd_ay2627
#> 37     1000000 2.00e-01     2025-04-01   2026-03-31            itd_ay2627
#> 38          NA 3.00e-01     2025-04-01   2026-03-31            itd_ay2627
#> 39      250000 0.00e+00     2026-04-01   2027-03-31      cleartax_old_new
#> 40      500000 5.00e-02     2026-04-01   2027-03-31      cleartax_old_new
#> 41     1000000 2.00e-01     2026-04-01   2027-03-31      cleartax_old_new
#> 42          NA 3.00e-01     2026-04-01   2027-03-31      cleartax_old_new
#> 43          NA 1.00e-01     2023-04-01   2024-03-31           memo_fb2023
#> 44          NA 1.00e-01     2024-04-01   2025-03-31              unlisted
#> 45          NA 1.50e-01     2023-04-01   2024-03-31           memo_fb2023
#> 46          NA 1.50e-01     2024-04-01   2025-03-31              unlisted
#> 47          NA 2.50e-01     2023-04-01   2024-03-31           memo_fb2023
#> 48          NA 2.50e-01     2024-04-01   2025-03-31              unlisted
#> 49          NA 1.00e-01     2025-04-01   2026-03-31            itd_ay2627
#> 50          NA 1.50e-01     2025-04-01   2026-03-31            itd_ay2627
#> 51          NA 2.50e-01     2025-04-01   2026-03-31            itd_ay2627
#> 52          NA 1.00e-01     2026-04-01   2027-03-31              unlisted
#> 53          NA 1.50e-01     2026-04-01   2027-03-31              unlisted
#> 54          NA 2.50e-01     2026-04-01   2027-03-31              unlisted
#> 55          NA 1.00e-01     2023-04-01   2024-03-31           memo_fb2023
#> 56          NA 1.00e-01     2024-04-01   2025-03-31              unlisted
#> 57          NA 1.50e-01     2023-04-01   2024-03-31           memo_fb2023
#> 58          NA 1.50e-01     2024-04-01   2025-03-31              unlisted
#> 59          NA 2.50e-01     2023-04-01   2024-03-31           memo_fb2023
#> 60          NA 2.50e-01     2024-04-01   2025-03-31              unlisted
#> 61          NA 3.70e-01     2023-04-01   2024-03-31           memo_fb2023
#> 62          NA 3.70e-01     2024-04-01   2025-03-31              unlisted
#> 63          NA 1.00e-01     2025-04-01   2026-03-31            itd_ay2627
#> 64          NA 1.50e-01     2025-04-01   2026-03-31            itd_ay2627
#> 65          NA 2.50e-01     2025-04-01   2026-03-31            itd_ay2627
#> 66          NA 3.70e-01     2025-04-01   2026-03-31            itd_ay2627
#> 67          NA 1.00e-01     2026-04-01   2027-03-31              unlisted
#> 68          NA 1.50e-01     2026-04-01   2027-03-31              unlisted
#> 69          NA 2.50e-01     2026-04-01   2027-03-31              unlisted
#> 70          NA 3.70e-01     2026-04-01   2027-03-31              unlisted
#> 71          NA 5.00e+04     2023-04-01   2024-03-31       cleartax_115bac
#> 72          NA 7.50e+04     2024-04-01   2027-03-31      cleartax_apr2024
#> 73          NA 5.00e+04     2023-04-01   2027-03-31      cleartax_old_new
#> 74          NA 2.50e+04     2023-04-01   2025-03-31       cleartax_115bac
#> 75          NA 6.00e+04     2025-04-01   2026-03-31            itd_ay2627
#> 76          NA 6.00e+04     2026-04-01   2027-03-31     upstox_budget2026
#> 77          NA 7.00e+05     2023-04-01   2024-03-31           memo_fb2023
#> 78          NA 7.00e+05     2024-04-01   2025-03-31            itd_ay2526
#> 79          NA 1.20e+06     2025-04-01   2026-03-31            itd_ay2627
#> 80          NA 1.20e+06     2026-04-01   2027-03-31     upstox_budget2026
#> 81          NA 1.00e+00     2023-04-01   2024-03-31     highlights_fa2023
#> 82          NA 1.00e+00     2024-04-01   2027-03-31       cleartax_115bac
#> 83          NA 1.25e+04     2023-04-01   2024-03-31      cleartax_old_new
#> 84          NA 1.25e+04     2024-04-01   2025-03-31            itd_ay2526
#> 85          NA 1.25e+04     2025-04-01   2026-03-31            itd_ay2627
#> 86          NA 1.25e+04     2026-04-01   2027-03-31      cleartax_old_new
#> 87          NA 5.00e+05     2023-04-01   2024-03-31           memo_fb2023
#> 88          NA 5.00e+05     2024-04-01   2025-03-31            itd_ay2526
#> 89          NA 5.00e+05     2025-04-01   2026-03-31            itd_ay2627
#> 90          NA 5.00e+05     2026-04-01   2027-03-31      cleartax_old_new
#> 91          NA 0.00e+00     2023-04-01   2027-03-31      cleartax_old_new
#> 92          NA 4.00e-02     2023-04-01   2027-03-31       itd_computation
#> 93          NA 4.00e-02     2023-04-01   2027-03-31       itd_computation
#> 94          NA 5.00e+04     2023-04-01   2024-03-31              unlisted
#> 95          NA 5.00e+04     2024-04-01   2025-03-31            itd_ay2526
#> 96          NA 5.00e+04     2025-04-01   2026-03-31            itd_ay2627
#> 97          NA 5.00e+04     2026-04-01   2027-03-31              unlisted
#> 98          NA 1.50e+05     2023-04-01   2024-03-31              unlisted
#> 99          NA 1.50e+05     2024-04-01   2025-03-31            itd_ay2526
#> 100         NA 1.50e+05     2025-04-01   2026-03-31            itd_ay2627
#> 101         NA 1.50e+05     2026-04-01   2027-03-31              unlisted
#> 102         NA 1.00e+05     2023-04-01   2024-03-31              unlisted
#> 103         NA 1.00e+05     2024-04-01   2025-03-31            itd_ay2526
#> 104         NA 1.00e+05     2025-04-01   2026-03-31            itd_ay2627
#> 105         NA 1.00e+05     2026-04-01   2027-03-31              unlisted
#> 106         NA 2.00e+05     2023-04-01   2024-03-31              unlisted
#> 107         NA 2.00e+05     2024-04-01   2025-03-31            itd_ay2526
#> 108         NA 2.00e+05     2025-04-01   2026-03-31            itd_ay2627
#> 109         NA 2.00e+05     2026-04-01   2027-03-31              unlisted
#> 110         NA 1.00e+04     2023-04-01   2025-03-31              unlisted
#> 111         NA 1.00e+04     2025-04-01   2026-03-31            itd_ay2627
#> 112         NA 1.00e+04     2026-04-01   2027-03-31              unlisted
#> 113         NA 1.00e-01     2023-04-01   2024-03-31 businesstoday_nps2024
#> 114         NA 1.40e-01     2024-04-01   2025-03-31            itd_ay2526
#> 115         NA 1.40e-01     2025-04-01   2026-03-31            itd_ay2627
#> 116         NA 1.40e-01     2026-04-01   2027-03-31 businesstoday_nps2026
#> 117         NA 1.40e-01     2023-04-01   2024-03-31 businesstoday_nps2024
#> 118         NA 1.40e-01     2024-04-01   2025-03-31            itd_ay2526
#> 119         NA 1.40e-01     2025-04-01   2026-03-31            itd_ay2627
#> 120         NA 1.40e-01     2026-04-01   2027-03-31 businesstoday_nps2026
#> 121         NA 1.00e-01     2023-04-01   2024-03-31 businesstoday_nps2024
#> 122         NA 1.00e-01     2024-04-01   2025-03-31            itd_ay2526
#> 123         NA 1.00e-01     2025-04-01   2026-03-31            itd_ay2627
#> 124         NA 1.00e-01     2026-04-01   2027-03-31 businesstoday_nps2026
#> 125         NA 1.40e-01     2023-04-01   2024-03-31 businesstoday_nps2024
#> 126         NA 1.40e-01     2024-04-01   2025-03-31            itd_ay2526
#> 127         NA 1.40e-01     2025-04-01   2026-03-31            itd_ay2627
#> 128         NA 1.40e-01     2026-04-01   2027-03-31 businesstoday_nps2026
#> 129         NA 5.00e+04     2023-04-01   2024-03-31      cleartax_old_new
#> 130         NA 5.00e+04     2024-04-01   2025-03-31      cleartax_old_new
#> 131         NA 5.00e+04     2025-04-01   2026-03-31     itd_senior_ay2627
#> 132         NA 5.00e+04     2026-04-01   2027-03-31      cleartax_old_new
#> 133     300000 0.00e+00     2023-04-01   2024-03-31      cleartax_old_new
#> 134     500000 5.00e-02     2023-04-01   2024-03-31      cleartax_old_new
#> 135    1000000 2.00e-01     2023-04-01   2024-03-31      cleartax_old_new
#> 136         NA 3.00e-01     2023-04-01   2024-03-31      cleartax_old_new
#> 137     500000 0.00e+00     2023-04-01   2024-03-31      cleartax_old_new
#> 138    1000000 2.00e-01     2023-04-01   2024-03-31      cleartax_old_new
#> 139         NA 3.00e-01     2023-04-01   2024-03-31      cleartax_old_new
#> 140     300000 0.00e+00     2024-04-01   2025-03-31      cleartax_old_new
#> 141     500000 5.00e-02     2024-04-01   2025-03-31      cleartax_old_new
#> 142    1000000 2.00e-01     2024-04-01   2025-03-31      cleartax_old_new
#> 143         NA 3.00e-01     2024-04-01   2025-03-31      cleartax_old_new
#> 144     500000 0.00e+00     2024-04-01   2025-03-31      cleartax_old_new
#> 145    1000000 2.00e-01     2024-04-01   2025-03-31      cleartax_old_new
#> 146         NA 3.00e-01     2024-04-01   2025-03-31      cleartax_old_new
#> 147     300000 0.00e+00     2025-04-01   2026-03-31     itd_senior_ay2627
#> 148     500000 5.00e-02     2025-04-01   2026-03-31     itd_senior_ay2627
#> 149    1000000 2.00e-01     2025-04-01   2026-03-31     itd_senior_ay2627
#> 150         NA 3.00e-01     2025-04-01   2026-03-31     itd_senior_ay2627
#> 151     500000 0.00e+00     2025-04-01   2026-03-31     itd_senior_ay2627
#> 152    1000000 2.00e-01     2025-04-01   2026-03-31     itd_senior_ay2627
#> 153         NA 3.00e-01     2025-04-01   2026-03-31     itd_senior_ay2627
#> 154     300000 0.00e+00     2026-04-01   2027-03-31      cleartax_old_new
#> 155     500000 5.00e-02     2026-04-01   2027-03-31      cleartax_old_new
#> 156    1000000 2.00e-01     2026-04-01   2027-03-31      cleartax_old_new
#> 157         NA 3.00e-01     2026-04-01   2027-03-31      cleartax_old_new
#> 158     500000 0.00e+00     2026-04-01   2027-03-31      cleartax_old_new
#> 159    1000000 2.00e-01     2026-04-01   2027-03-31      cleartax_old_new
#> 160         NA 3.00e-01     2026-04-01   2027-03-31      cleartax_old_new
#>                                                       title
#> 1              Memorandum explaining the Finance Bill, 2023
#> 2              Memorandum explaining the Finance Bill, 2023
#> 3              Memorandum explaining the Finance Bill, 2023
#> 4              Memorandum explaining the Finance Bill, 2023
#> 5              Memorandum explaining the Finance Bill, 2023
#> 6              Memorandum explaining the Finance Bill, 2023
#> 7                          Salaried individuals, AY 2025-26
#> 8                          Salaried individuals, AY 2025-26
#> 9                          Salaried individuals, AY 2025-26
#> 10                         Salaried individuals, AY 2025-26
#> 11                         Salaried individuals, AY 2025-26
#> 12                         Salaried individuals, AY 2025-26
#> 13                         Salaried individuals, AY 2026-27
#> 14                         Salaried individuals, AY 2026-27
#> 15                         Salaried individuals, AY 2026-27
#> 16                         Salaried individuals, AY 2026-27
#> 17                         Salaried individuals, AY 2026-27
#> 18                         Salaried individuals, AY 2026-27
#> 19                         Salaried individuals, AY 2026-27
#> 20                    Budget 2026: slabs unchanged (Upstox)
#> 21                    Budget 2026: slabs unchanged (Upstox)
#> 22                    Budget 2026: slabs unchanged (Upstox)
#> 23                    Budget 2026: slabs unchanged (Upstox)
#> 24                    Budget 2026: slabs unchanged (Upstox)
#> 25                    Budget 2026: slabs unchanged (Upstox)
#> 26                    Budget 2026: slabs unchanged (Upstox)
#> 27             Memorandum explaining the Finance Bill, 2023
#> 28             Memorandum explaining the Finance Bill, 2023
#> 29             Memorandum explaining the Finance Bill, 2023
#> 30             Memorandum explaining the Finance Bill, 2023
#> 31                         Salaried individuals, AY 2025-26
#> 32                         Salaried individuals, AY 2025-26
#> 33                         Salaried individuals, AY 2025-26
#> 34                         Salaried individuals, AY 2025-26
#> 35                         Salaried individuals, AY 2026-27
#> 36                         Salaried individuals, AY 2026-27
#> 37                         Salaried individuals, AY 2026-27
#> 38                         Salaried individuals, AY 2026-27
#> 39                             Old vs new regime (ClearTax)
#> 40                             Old vs new regime (ClearTax)
#> 41                             Old vs new regime (ClearTax)
#> 42                             Old vs new regime (ClearTax)
#> 43             Memorandum explaining the Finance Bill, 2023
#> 44                       No source recorded for this period
#> 45             Memorandum explaining the Finance Bill, 2023
#> 46                       No source recorded for this period
#> 47             Memorandum explaining the Finance Bill, 2023
#> 48                       No source recorded for this period
#> 49                         Salaried individuals, AY 2026-27
#> 50                         Salaried individuals, AY 2026-27
#> 51                         Salaried individuals, AY 2026-27
#> 52                       No source recorded for this period
#> 53                       No source recorded for this period
#> 54                       No source recorded for this period
#> 55             Memorandum explaining the Finance Bill, 2023
#> 56                       No source recorded for this period
#> 57             Memorandum explaining the Finance Bill, 2023
#> 58                       No source recorded for this period
#> 59             Memorandum explaining the Finance Bill, 2023
#> 60                       No source recorded for this period
#> 61             Memorandum explaining the Finance Bill, 2023
#> 62                       No source recorded for this period
#> 63                         Salaried individuals, AY 2026-27
#> 64                         Salaried individuals, AY 2026-27
#> 65                         Salaried individuals, AY 2026-27
#> 66                         Salaried individuals, AY 2026-27
#> 67                       No source recorded for this period
#> 68                       No source recorded for this period
#> 69                       No source recorded for this period
#> 70                       No source recorded for this period
#> 71                      Section 115BAC explained (ClearTax)
#> 72                       Changes from April 2024 (ClearTax)
#> 73                             Old vs new regime (ClearTax)
#> 74                      Section 115BAC explained (ClearTax)
#> 75                         Salaried individuals, AY 2026-27
#> 76                    Budget 2026: slabs unchanged (Upstox)
#> 77             Memorandum explaining the Finance Bill, 2023
#> 78                         Salaried individuals, AY 2025-26
#> 79                         Salaried individuals, AY 2026-27
#> 80                    Budget 2026: slabs unchanged (Upstox)
#> 81  Highlights of Finance Act, 2023 (Income Tax Department)
#> 82                      Section 115BAC explained (ClearTax)
#> 83                             Old vs new regime (ClearTax)
#> 84                         Salaried individuals, AY 2025-26
#> 85                         Salaried individuals, AY 2026-27
#> 86                             Old vs new regime (ClearTax)
#> 87             Memorandum explaining the Finance Bill, 2023
#> 88                         Salaried individuals, AY 2025-26
#> 89                         Salaried individuals, AY 2026-27
#> 90                             Old vs new regime (ClearTax)
#> 91                             Old vs new regime (ClearTax)
#> 92                       Computation of tax for individuals
#> 93                       Computation of tax for individuals
#> 94                       No source recorded for this period
#> 95                         Salaried individuals, AY 2025-26
#> 96                         Salaried individuals, AY 2026-27
#> 97                       No source recorded for this period
#> 98                       No source recorded for this period
#> 99                         Salaried individuals, AY 2025-26
#> 100                        Salaried individuals, AY 2026-27
#> 101                      No source recorded for this period
#> 102                      No source recorded for this period
#> 103                        Salaried individuals, AY 2025-26
#> 104                        Salaried individuals, AY 2026-27
#> 105                      No source recorded for this period
#> 106                      No source recorded for this period
#> 107                        Salaried individuals, AY 2025-26
#> 108                        Salaried individuals, AY 2026-27
#> 109                      No source recorded for this period
#> 110                      No source recorded for this period
#> 111                        Salaried individuals, AY 2026-27
#> 112                      No source recorded for this period
#> 113  Budget 2024 raises employer NPS limit (Business Today)
#> 114                        Salaried individuals, AY 2025-26
#> 115                        Salaried individuals, AY 2026-27
#> 116       Employer NPS in tax year 2026-27 (Business Today)
#> 117  Budget 2024 raises employer NPS limit (Business Today)
#> 118                        Salaried individuals, AY 2025-26
#> 119                        Salaried individuals, AY 2026-27
#> 120       Employer NPS in tax year 2026-27 (Business Today)
#> 121  Budget 2024 raises employer NPS limit (Business Today)
#> 122                        Salaried individuals, AY 2025-26
#> 123                        Salaried individuals, AY 2026-27
#> 124       Employer NPS in tax year 2026-27 (Business Today)
#> 125  Budget 2024 raises employer NPS limit (Business Today)
#> 126                        Salaried individuals, AY 2025-26
#> 127                        Salaried individuals, AY 2026-27
#> 128       Employer NPS in tax year 2026-27 (Business Today)
#> 129                            Old vs new regime (ClearTax)
#> 130                            Old vs new regime (ClearTax)
#> 131            Senior and super senior citizens, AY 2026-27
#> 132                            Old vs new regime (ClearTax)
#> 133                            Old vs new regime (ClearTax)
#> 134                            Old vs new regime (ClearTax)
#> 135                            Old vs new regime (ClearTax)
#> 136                            Old vs new regime (ClearTax)
#> 137                            Old vs new regime (ClearTax)
#> 138                            Old vs new regime (ClearTax)
#> 139                            Old vs new regime (ClearTax)
#> 140                            Old vs new regime (ClearTax)
#> 141                            Old vs new regime (ClearTax)
#> 142                            Old vs new regime (ClearTax)
#> 143                            Old vs new regime (ClearTax)
#> 144                            Old vs new regime (ClearTax)
#> 145                            Old vs new regime (ClearTax)
#> 146                            Old vs new regime (ClearTax)
#> 147            Senior and super senior citizens, AY 2026-27
#> 148            Senior and super senior citizens, AY 2026-27
#> 149            Senior and super senior citizens, AY 2026-27
#> 150            Senior and super senior citizens, AY 2026-27
#> 151            Senior and super senior citizens, AY 2026-27
#> 152            Senior and super senior citizens, AY 2026-27
#> 153            Senior and super senior citizens, AY 2026-27
#> 154                            Old vs new regime (ClearTax)
#> 155                            Old vs new regime (ClearTax)
#> 156                            Old vs new regime (ClearTax)
#> 157                            Old vs new regime (ClearTax)
#> 158                            Old vs new regime (ClearTax)
#> 159                            Old vs new regime (ClearTax)
#> 160                            Old vs new regime (ClearTax)
#>                                                                                                                                                                                           url
#> 1                                                                                                                                   https://www.indiabudget.gov.in/budget2023-24/doc/memo.pdf
#> 2                                                                                                                                   https://www.indiabudget.gov.in/budget2023-24/doc/memo.pdf
#> 3                                                                                                                                   https://www.indiabudget.gov.in/budget2023-24/doc/memo.pdf
#> 4                                                                                                                                   https://www.indiabudget.gov.in/budget2023-24/doc/memo.pdf
#> 5                                                                                                                                   https://www.indiabudget.gov.in/budget2023-24/doc/memo.pdf
#> 6                                                                                                                                   https://www.indiabudget.gov.in/budget2023-24/doc/memo.pdf
#> 7                                                                                                               https://www.incometax.gov.in/iec/foportal/help/individual/return-applicable-3
#> 8                                                                                                               https://www.incometax.gov.in/iec/foportal/help/individual/return-applicable-3
#> 9                                                                                                               https://www.incometax.gov.in/iec/foportal/help/individual/return-applicable-3
#> 10                                                                                                              https://www.incometax.gov.in/iec/foportal/help/individual/return-applicable-3
#> 11                                                                                                              https://www.incometax.gov.in/iec/foportal/help/individual/return-applicable-3
#> 12                                                                                                              https://www.incometax.gov.in/iec/foportal/help/individual/return-applicable-3
#> 13                                                                                                              https://www.incometax.gov.in/iec/foportal/help/individual/return-applicable-1
#> 14                                                                                                              https://www.incometax.gov.in/iec/foportal/help/individual/return-applicable-1
#> 15                                                                                                              https://www.incometax.gov.in/iec/foportal/help/individual/return-applicable-1
#> 16                                                                                                              https://www.incometax.gov.in/iec/foportal/help/individual/return-applicable-1
#> 17                                                                                                              https://www.incometax.gov.in/iec/foportal/help/individual/return-applicable-1
#> 18                                                                                                              https://www.incometax.gov.in/iec/foportal/help/individual/return-applicable-1
#> 19                                                                                                              https://www.incometax.gov.in/iec/foportal/help/individual/return-applicable-1
#> 20                            https://upstox.com/news/personal-finance/tax/budget-2026-no-change-in-income-tax-slab-this-year-here-are-the-details-of-new-and-old-tax-regimes/article-188679/
#> 21                            https://upstox.com/news/personal-finance/tax/budget-2026-no-change-in-income-tax-slab-this-year-here-are-the-details-of-new-and-old-tax-regimes/article-188679/
#> 22                            https://upstox.com/news/personal-finance/tax/budget-2026-no-change-in-income-tax-slab-this-year-here-are-the-details-of-new-and-old-tax-regimes/article-188679/
#> 23                            https://upstox.com/news/personal-finance/tax/budget-2026-no-change-in-income-tax-slab-this-year-here-are-the-details-of-new-and-old-tax-regimes/article-188679/
#> 24                            https://upstox.com/news/personal-finance/tax/budget-2026-no-change-in-income-tax-slab-this-year-here-are-the-details-of-new-and-old-tax-regimes/article-188679/
#> 25                            https://upstox.com/news/personal-finance/tax/budget-2026-no-change-in-income-tax-slab-this-year-here-are-the-details-of-new-and-old-tax-regimes/article-188679/
#> 26                            https://upstox.com/news/personal-finance/tax/budget-2026-no-change-in-income-tax-slab-this-year-here-are-the-details-of-new-and-old-tax-regimes/article-188679/
#> 27                                                                                                                                  https://www.indiabudget.gov.in/budget2023-24/doc/memo.pdf
#> 28                                                                                                                                  https://www.indiabudget.gov.in/budget2023-24/doc/memo.pdf
#> 29                                                                                                                                  https://www.indiabudget.gov.in/budget2023-24/doc/memo.pdf
#> 30                                                                                                                                  https://www.indiabudget.gov.in/budget2023-24/doc/memo.pdf
#> 31                                                                                                              https://www.incometax.gov.in/iec/foportal/help/individual/return-applicable-3
#> 32                                                                                                              https://www.incometax.gov.in/iec/foportal/help/individual/return-applicable-3
#> 33                                                                                                              https://www.incometax.gov.in/iec/foportal/help/individual/return-applicable-3
#> 34                                                                                                              https://www.incometax.gov.in/iec/foportal/help/individual/return-applicable-3
#> 35                                                                                                              https://www.incometax.gov.in/iec/foportal/help/individual/return-applicable-1
#> 36                                                                                                              https://www.incometax.gov.in/iec/foportal/help/individual/return-applicable-1
#> 37                                                                                                              https://www.incometax.gov.in/iec/foportal/help/individual/return-applicable-1
#> 38                                                                                                              https://www.incometax.gov.in/iec/foportal/help/individual/return-applicable-1
#> 39                                                                                                                                     https://cleartax.in/s/old-tax-regime-vs-new-tax-regime
#> 40                                                                                                                                     https://cleartax.in/s/old-tax-regime-vs-new-tax-regime
#> 41                                                                                                                                     https://cleartax.in/s/old-tax-regime-vs-new-tax-regime
#> 42                                                                                                                                     https://cleartax.in/s/old-tax-regime-vs-new-tax-regime
#> 43                                                                                                                                  https://www.indiabudget.gov.in/budget2023-24/doc/memo.pdf
#> 44                                                                                                                                                                                       <NA>
#> 45                                                                                                                                  https://www.indiabudget.gov.in/budget2023-24/doc/memo.pdf
#> 46                                                                                                                                                                                       <NA>
#> 47                                                                                                                                  https://www.indiabudget.gov.in/budget2023-24/doc/memo.pdf
#> 48                                                                                                                                                                                       <NA>
#> 49                                                                                                              https://www.incometax.gov.in/iec/foportal/help/individual/return-applicable-1
#> 50                                                                                                              https://www.incometax.gov.in/iec/foportal/help/individual/return-applicable-1
#> 51                                                                                                              https://www.incometax.gov.in/iec/foportal/help/individual/return-applicable-1
#> 52                                                                                                                                                                                       <NA>
#> 53                                                                                                                                                                                       <NA>
#> 54                                                                                                                                                                                       <NA>
#> 55                                                                                                                                  https://www.indiabudget.gov.in/budget2023-24/doc/memo.pdf
#> 56                                                                                                                                                                                       <NA>
#> 57                                                                                                                                  https://www.indiabudget.gov.in/budget2023-24/doc/memo.pdf
#> 58                                                                                                                                                                                       <NA>
#> 59                                                                                                                                  https://www.indiabudget.gov.in/budget2023-24/doc/memo.pdf
#> 60                                                                                                                                                                                       <NA>
#> 61                                                                                                                                  https://www.indiabudget.gov.in/budget2023-24/doc/memo.pdf
#> 62                                                                                                                                                                                       <NA>
#> 63                                                                                                              https://www.incometax.gov.in/iec/foportal/help/individual/return-applicable-1
#> 64                                                                                                              https://www.incometax.gov.in/iec/foportal/help/individual/return-applicable-1
#> 65                                                                                                              https://www.incometax.gov.in/iec/foportal/help/individual/return-applicable-1
#> 66                                                                                                              https://www.incometax.gov.in/iec/foportal/help/individual/return-applicable-1
#> 67                                                                                                                                                                                       <NA>
#> 68                                                                                                                                                                                       <NA>
#> 69                                                                                                                                                                                       <NA>
#> 70                                                                                                                                                                                       <NA>
#> 71                                                                                                                      https://cleartax.in/s/section-115bac-features-new-tax-regime-benefits
#> 72                                                                                                                                   https://cleartax.in/s/income-tax-changes-from-april-2024
#> 73                                                                                                                                     https://cleartax.in/s/old-tax-regime-vs-new-tax-regime
#> 74                                                                                                                      https://cleartax.in/s/section-115bac-features-new-tax-regime-benefits
#> 75                                                                                                              https://www.incometax.gov.in/iec/foportal/help/individual/return-applicable-1
#> 76                            https://upstox.com/news/personal-finance/tax/budget-2026-no-change-in-income-tax-slab-this-year-here-are-the-details-of-new-and-old-tax-regimes/article-188679/
#> 77                                                                                                                                  https://www.indiabudget.gov.in/budget2023-24/doc/memo.pdf
#> 78                                                                                                              https://www.incometax.gov.in/iec/foportal/help/individual/return-applicable-3
#> 79                                                                                                              https://www.incometax.gov.in/iec/foportal/help/individual/return-applicable-1
#> 80                            https://upstox.com/news/personal-finance/tax/budget-2026-no-change-in-income-tax-slab-this-year-here-are-the-details-of-new-and-old-tax-regimes/article-188679/
#> 81                                                         https://www.incometaxindia.gov.in/documents/20117/14614782/Highlights-of-Finance-Act-2023.pdf/60ae4c1d-f3df-f820-b8ef-f7d795ddc767
#> 82                                                                                                                      https://cleartax.in/s/section-115bac-features-new-tax-regime-benefits
#> 83                                                                                                                                     https://cleartax.in/s/old-tax-regime-vs-new-tax-regime
#> 84                                                                                                              https://www.incometax.gov.in/iec/foportal/help/individual/return-applicable-3
#> 85                                                                                                              https://www.incometax.gov.in/iec/foportal/help/individual/return-applicable-1
#> 86                                                                                                                                     https://cleartax.in/s/old-tax-regime-vs-new-tax-regime
#> 87                                                                                                                                  https://www.indiabudget.gov.in/budget2023-24/doc/memo.pdf
#> 88                                                                                                              https://www.incometax.gov.in/iec/foportal/help/individual/return-applicable-3
#> 89                                                                                                              https://www.incometax.gov.in/iec/foportal/help/individual/return-applicable-1
#> 90                                                                                                                                     https://cleartax.in/s/old-tax-regime-vs-new-tax-regime
#> 91                                                                                                                                     https://cleartax.in/s/old-tax-regime-vs-new-tax-regime
#> 92                                                                                                                    https://www.incometaxindia.gov.in/w/computation-of-tax-for-individual-1
#> 93                                                                                                                    https://www.incometaxindia.gov.in/w/computation-of-tax-for-individual-1
#> 94                                                                                                                                                                                       <NA>
#> 95                                                                                                              https://www.incometax.gov.in/iec/foportal/help/individual/return-applicable-3
#> 96                                                                                                              https://www.incometax.gov.in/iec/foportal/help/individual/return-applicable-1
#> 97                                                                                                                                                                                       <NA>
#> 98                                                                                                                                                                                       <NA>
#> 99                                                                                                              https://www.incometax.gov.in/iec/foportal/help/individual/return-applicable-3
#> 100                                                                                                             https://www.incometax.gov.in/iec/foportal/help/individual/return-applicable-1
#> 101                                                                                                                                                                                      <NA>
#> 102                                                                                                                                                                                      <NA>
#> 103                                                                                                             https://www.incometax.gov.in/iec/foportal/help/individual/return-applicable-3
#> 104                                                                                                             https://www.incometax.gov.in/iec/foportal/help/individual/return-applicable-1
#> 105                                                                                                                                                                                      <NA>
#> 106                                                                                                                                                                                      <NA>
#> 107                                                                                                             https://www.incometax.gov.in/iec/foportal/help/individual/return-applicable-3
#> 108                                                                                                             https://www.incometax.gov.in/iec/foportal/help/individual/return-applicable-1
#> 109                                                                                                                                                                                      <NA>
#> 110                                                                                                                                                                                      <NA>
#> 111                                                                                                             https://www.incometax.gov.in/iec/foportal/help/individual/return-applicable-1
#> 112                                                                                                                                                                                      <NA>
#> 113 https://www.businesstoday.in/union-budget/story/union-budget-2024-nps-contribution-limit-for-employers-in-private-sector-raised-to-14-from-10-of-employees-basic-salary-438364-2024-07-23
#> 114                                                                                                             https://www.incometax.gov.in/iec/foportal/help/individual/return-applicable-3
#> 115                                                                                                             https://www.incometax.gov.in/iec/foportal/help/individual/return-applicable-1
#> 116                 https://businesstoday.in/personal-finance/retirement-planning/story/how-employer-contributions-to-nps-can-push-effective-tax-free-income-to-rs13-5-lakh-536714-2026-06-13
#> 117 https://www.businesstoday.in/union-budget/story/union-budget-2024-nps-contribution-limit-for-employers-in-private-sector-raised-to-14-from-10-of-employees-basic-salary-438364-2024-07-23
#> 118                                                                                                             https://www.incometax.gov.in/iec/foportal/help/individual/return-applicable-3
#> 119                                                                                                             https://www.incometax.gov.in/iec/foportal/help/individual/return-applicable-1
#> 120                 https://businesstoday.in/personal-finance/retirement-planning/story/how-employer-contributions-to-nps-can-push-effective-tax-free-income-to-rs13-5-lakh-536714-2026-06-13
#> 121 https://www.businesstoday.in/union-budget/story/union-budget-2024-nps-contribution-limit-for-employers-in-private-sector-raised-to-14-from-10-of-employees-basic-salary-438364-2024-07-23
#> 122                                                                                                             https://www.incometax.gov.in/iec/foportal/help/individual/return-applicable-3
#> 123                                                                                                             https://www.incometax.gov.in/iec/foportal/help/individual/return-applicable-1
#> 124                 https://businesstoday.in/personal-finance/retirement-planning/story/how-employer-contributions-to-nps-can-push-effective-tax-free-income-to-rs13-5-lakh-536714-2026-06-13
#> 125 https://www.businesstoday.in/union-budget/story/union-budget-2024-nps-contribution-limit-for-employers-in-private-sector-raised-to-14-from-10-of-employees-basic-salary-438364-2024-07-23
#> 126                                                                                                             https://www.incometax.gov.in/iec/foportal/help/individual/return-applicable-3
#> 127                                                                                                             https://www.incometax.gov.in/iec/foportal/help/individual/return-applicable-1
#> 128                 https://businesstoday.in/personal-finance/retirement-planning/story/how-employer-contributions-to-nps-can-push-effective-tax-free-income-to-rs13-5-lakh-536714-2026-06-13
#> 129                                                                                                                                    https://cleartax.in/s/old-tax-regime-vs-new-tax-regime
#> 130                                                                                                                                    https://cleartax.in/s/old-tax-regime-vs-new-tax-regime
#> 131                                                                                                             https://www.incometax.gov.in/iec/foportal/help/individual/return-applicable-2
#> 132                                                                                                                                    https://cleartax.in/s/old-tax-regime-vs-new-tax-regime
#> 133                                                                                                                                    https://cleartax.in/s/old-tax-regime-vs-new-tax-regime
#> 134                                                                                                                                    https://cleartax.in/s/old-tax-regime-vs-new-tax-regime
#> 135                                                                                                                                    https://cleartax.in/s/old-tax-regime-vs-new-tax-regime
#> 136                                                                                                                                    https://cleartax.in/s/old-tax-regime-vs-new-tax-regime
#> 137                                                                                                                                    https://cleartax.in/s/old-tax-regime-vs-new-tax-regime
#> 138                                                                                                                                    https://cleartax.in/s/old-tax-regime-vs-new-tax-regime
#> 139                                                                                                                                    https://cleartax.in/s/old-tax-regime-vs-new-tax-regime
#> 140                                                                                                                                    https://cleartax.in/s/old-tax-regime-vs-new-tax-regime
#> 141                                                                                                                                    https://cleartax.in/s/old-tax-regime-vs-new-tax-regime
#> 142                                                                                                                                    https://cleartax.in/s/old-tax-regime-vs-new-tax-regime
#> 143                                                                                                                                    https://cleartax.in/s/old-tax-regime-vs-new-tax-regime
#> 144                                                                                                                                    https://cleartax.in/s/old-tax-regime-vs-new-tax-regime
#> 145                                                                                                                                    https://cleartax.in/s/old-tax-regime-vs-new-tax-regime
#> 146                                                                                                                                    https://cleartax.in/s/old-tax-regime-vs-new-tax-regime
#> 147                                                                                                             https://www.incometax.gov.in/iec/foportal/help/individual/return-applicable-2
#> 148                                                                                                             https://www.incometax.gov.in/iec/foportal/help/individual/return-applicable-2
#> 149                                                                                                             https://www.incometax.gov.in/iec/foportal/help/individual/return-applicable-2
#> 150                                                                                                             https://www.incometax.gov.in/iec/foportal/help/individual/return-applicable-2
#> 151                                                                                                             https://www.incometax.gov.in/iec/foportal/help/individual/return-applicable-2
#> 152                                                                                                             https://www.incometax.gov.in/iec/foportal/help/individual/return-applicable-2
#> 153                                                                                                             https://www.incometax.gov.in/iec/foportal/help/individual/return-applicable-2
#> 154                                                                                                                                    https://cleartax.in/s/old-tax-regime-vs-new-tax-regime
#> 155                                                                                                                                    https://cleartax.in/s/old-tax-regime-vs-new-tax-regime
#> 156                                                                                                                                    https://cleartax.in/s/old-tax-regime-vs-new-tax-regime
#> 157                                                                                                                                    https://cleartax.in/s/old-tax-regime-vs-new-tax-regime
#> 158                                                                                                                                    https://cleartax.in/s/old-tax-regime-vs-new-tax-regime
#> 159                                                                                                                                    https://cleartax.in/s/old-tax-regime-vs-new-tax-regime
#> 160                                                                                                                                    https://cleartax.in/s/old-tax-regime-vs-new-tax-regime
#>          label
#> 1     Official
#> 2     Official
#> 3     Official
#> 4     Official
#> 5     Official
#> 6     Official
#> 7     Official
#> 8     Official
#> 9     Official
#> 10    Official
#> 11    Official
#> 12    Official
#> 13    Official
#> 14    Official
#> 15    Official
#> 16    Official
#> 17    Official
#> 18    Official
#> 19    Official
#> 20   Secondary
#> 21   Secondary
#> 22   Secondary
#> 23   Secondary
#> 24   Secondary
#> 25   Secondary
#> 26   Secondary
#> 27    Official
#> 28    Official
#> 29    Official
#> 30    Official
#> 31    Official
#> 32    Official
#> 33    Official
#> 34    Official
#> 35    Official
#> 36    Official
#> 37    Official
#> 38    Official
#> 39   Secondary
#> 40   Secondary
#> 41   Secondary
#> 42   Secondary
#> 43    Official
#> 44  Unverified
#> 45    Official
#> 46  Unverified
#> 47    Official
#> 48  Unverified
#> 49    Official
#> 50    Official
#> 51    Official
#> 52  Unverified
#> 53  Unverified
#> 54  Unverified
#> 55    Official
#> 56  Unverified
#> 57    Official
#> 58  Unverified
#> 59    Official
#> 60  Unverified
#> 61    Official
#> 62  Unverified
#> 63    Official
#> 64    Official
#> 65    Official
#> 66    Official
#> 67  Unverified
#> 68  Unverified
#> 69  Unverified
#> 70  Unverified
#> 71   Secondary
#> 72   Secondary
#> 73   Secondary
#> 74   Secondary
#> 75    Official
#> 76   Secondary
#> 77    Official
#> 78    Official
#> 79    Official
#> 80   Secondary
#> 81    Official
#> 82   Secondary
#> 83   Secondary
#> 84    Official
#> 85    Official
#> 86   Secondary
#> 87    Official
#> 88    Official
#> 89    Official
#> 90   Secondary
#> 91   Secondary
#> 92    Official
#> 93    Official
#> 94  Unverified
#> 95    Official
#> 96    Official
#> 97  Unverified
#> 98  Unverified
#> 99    Official
#> 100   Official
#> 101 Unverified
#> 102 Unverified
#> 103   Official
#> 104   Official
#> 105 Unverified
#> 106 Unverified
#> 107   Official
#> 108   Official
#> 109 Unverified
#> 110 Unverified
#> 111   Official
#> 112 Unverified
#> 113  Secondary
#> 114   Official
#> 115   Official
#> 116  Secondary
#> 117  Secondary
#> 118   Official
#> 119   Official
#> 120  Secondary
#> 121  Secondary
#> 122   Official
#> 123   Official
#> 124  Secondary
#> 125  Secondary
#> 126   Official
#> 127   Official
#> 128  Secondary
#> 129  Secondary
#> 130  Secondary
#> 131   Official
#> 132  Secondary
#> 133  Secondary
#> 134  Secondary
#> 135  Secondary
#> 136  Secondary
#> 137  Secondary
#> 138  Secondary
#> 139  Secondary
#> 140  Secondary
#> 141  Secondary
#> 142  Secondary
#> 143  Secondary
#> 144  Secondary
#> 145  Secondary
#> 146  Secondary
#> 147   Official
#> 148   Official
#> 149   Official
#> 150   Official
#> 151   Official
#> 152   Official
#> 153   Official
#> 154  Secondary
#> 155  Secondary
#> 156  Secondary
#> 157  Secondary
#> 158  Secondary
#> 159  Secondary
#> 160  Secondary
```
