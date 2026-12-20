# Columns of a tax file

what each column of the input of
[`tax_payable()`](https://poduval.github.io/arthacalc/reference/tax_payable.md)
holds, for the template and its guide

## Usage

``` r
tax_template()
```

## Value

a data frame of `column`, `required` (`TRUE` or `FALSE`), `meaning` and
`example` (text; the example values make one valid row)

## Examples

``` r
tax_template()
#>             column required
#> 1               id     TRUE
#> 2    annual_income     TRUE
#> 3   financial_year    FALSE
#> 4       tax_regime    FALSE
#> 5              age    FALSE
#> 6     declared_NPS    FALSE
#> 7     declared_80C    FALSE
#> 8     declared_80D    FALSE
#> 9     declared_24B    FALSE
#> 10  declared_80TTA    FALSE
#> 11  declared_80TTB    FALSE
#> 12 declared_80CCD2    FALSE
#> 13        basic_da    FALSE
#> 14   employer_type    FALSE
#> 15      exempt_HRA    FALSE
#>                                                                                                                                               meaning
#> 1                                                                         A name for the row, such as an employee number. Each one must be different.
#> 2                                                                                        Salary income for the year, in rupees, before any deduction.
#> 3                                                       The year the financial year starts in: 2026 means 2026-27. Supported: 2023, 2024, 2025, 2026.
#> 4                                                                                                                     new or old. The default is new.
#> 5                                                   Age in years. From 60 the senior citizen slabs apply in the old regime, and 80TTB replaces 80TTA.
#> 6                                                                                        Own NPS contribution, 80CCD(1B), in rupees. Old regime only.
#> 7                                                                                           Savings and investments, 80C, in rupees. Old regime only.
#> 8                                                                                                  Health insurance, 80D, in rupees. Old regime only.
#> 9                                                                                              Home loan interest, 24(b), in rupees. Old regime only.
#> 10                                                                             Savings account interest, 80TTA, in rupees. Under 60. Old regime only.
#> 11                                                                              Deposit interest, 80TTB, in rupees. Age 60 and over. Old regime only.
#> 12 Employer NPS contribution, 80CCD(2), in rupees. Counts in both regimes, up to a share of basic salary; then basic_da and employer_type are needed.
#> 13                                                Basic salary plus dearness allowance for the year, in rupees. Needed when declared_80CCD2 is given.
#> 14                         other or government. Decides the share of basic salary that counts for employer NPS. Needed when declared_80CCD2 is given.
#> 15                                                                             The tax free part of house rent allowance, in rupees. Old regime only.
#>    example
#> 1     A001
#> 2  1200000
#> 3     2026
#> 4      new
#> 5       30
#> 6    50000
#> 7   150000
#> 8    25000
#> 9   200000
#> 10    5000
#> 11        
#> 12   60000
#> 13  600000
#> 14   other
#> 15  100000
```
