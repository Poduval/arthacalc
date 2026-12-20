# Getting started with arthacalc

arthacalc is a set of simple financial calculators for India. Every
calculator works the same way:

1.  Give it one value, or a table of many people or bills.
2.  Get a table back, with the working and not only the final number.
3.  Use [`print()`](https://rdrr.io/r/base/print.html),
    [`summary()`](https://rdrr.io/r/base/summary.html) and
    [`plot()`](https://rdrr.io/r/graphics/plot.default.html) on the
    result.

All amounts are in rupees. The results are estimates for learning, not
professional advice.

``` r

library(arthacalc)
```

## Income tax

[`tax_payable()`](https://poduval.github.io/arthacalc/reference/tax_payable.md)
works out income tax under the new regime (the default) or the old one,
for the financial year you choose (`2026` means FY 2026-27).

``` r

tax_payable(1150000)
#>   id taxable_amount tax_value financial_year
#> 1  1        1075000         0           2026
tax_payable(1150000, tax_regime = "old")
#>   id taxable_amount tax_value financial_year
#> 1  1        1100000    148200           2026
```

For many people, or for investments, give a table. Only `id` and
`annual_income` are needed.

``` r

people <- data.frame(
  id = 1:3,
  annual_income = c(800000, 1500000, 3000000),
  tax_regime = c("new", "old", "new"),
  declared_80C = c(0, 150000, 0)
)
result <- tax_payable(people)
result
#>   id taxable_amount tax_value financial_year
#> 1  1         725000         0           2026
#> 2  2        1300000    210600           2026
#> 3  3        2925000    475800           2026
```

``` r

summary(result)
#> Income tax summary (rupees)
#>  financial_year tax_regime taxpayers missing annual_income taxable_amount
#>            2026        new         2       0       3800000        3650000
#>            2026        old         1       0       1500000        1300000
#>  rebate_under_87A surcharge tax_value effective_rate
#>             16250         0    475800      0.1252105
#>                 0         0    210600      0.1404000
plot(result)
```

![](getting-started_files/figure-html/unnamed-chunk-5-1.png)

### Old or new regime?

[`compare_regimes()`](https://poduval.github.io/arthacalc/reference/compare_regimes.md)
shows which regime is cheaper and the deductions at which the old one
would catch up.

``` r

compare_regimes(1500000)
#>   id tax_new tax_old better_regime tax_saving break_even_deduction
#> 1  1   97500  257400           new     159900               543750
```

### House Rent Allowance

[`hra_exemption()`](https://poduval.github.io/arthacalc/reference/hra_exemption.md)
gives the tax free part of HRA (old regime). Pass it on to the tax
calculators as `exempt_HRA`.

``` r

rent <- hra_exemption(600000, hra_received = 300000, rent_paid = 360000, city = "Pune")
rent
#>   id city exempt_HRA taxable_HRA financial_year
#> 1  1 Pune      3e+05           0           2026
```

## GST

[`gst_calculator()`](https://poduval.github.io/arthacalc/reference/gst_calculator.md)
adds GST to a price, or takes it out of a price that already includes
it. You give the rate.

``` r

gst_calculator(10000, rate = 18)
#>   id rate taxable_value cgst sgst igst total
#> 1  1   18         10000  900  900    0 11800
gst_calculator(11800, rate = 18, inclusive = TRUE, supply_type = "inter")
#>   id rate taxable_value cgst sgst igst total
#> 1  1   18         10000    0    0 1800 11800
```

## Loans

[`loan_schedular()`](https://poduval.github.io/arthacalc/reference/loan_schedular.md)
gives the EMI and the repayment schedule.
[`schedule()`](https://poduval.github.io/arthacalc/reference/schedule.md)
sums it up by year or by financial year.

``` r

loan <- loan_schedular(1000000, annual_rate = 9, months = 60, start_date = "2026-05-05")
loan
#>   id      emi months_paid total_interest total_paid
#> 1  1 20758.36          60       245501.3    1245501
schedule(loan, by = "year")
#>   id financial_year   interest principal prepayment
#> 1  1           2026 76906.0090 151435.90          0
#> 2  1           2027 69064.5080 180035.75          0
#> 3  1           2028 52175.9123 196924.35          0
#> 4  1           2029 33703.0499 215397.21          0
#> 5  1           2030 13497.3056 235602.96          0
#> 6  1           2031   154.5287  20603.83          0
```

## Property, filing and gratuity

``` r

house_property_income(360000, municipal_tax = 20000, loan_interest = 500000, tax_regime = "old")
#>   id income_from_property loss_set_off loss_carried_forward
#> 1  1              -262000        2e+05                62000
late_filing_cost(1200000, tax_unpaid = 20000, filing_date = "2026-09-15", financial_year = 2025)
#>   id months_late late_fee interest total_cost
#> 1  1           2     5000      400       5400
gratuity_payable(50000, years = 7)
#>   id  payable   exempt taxable
#> 1  1 201923.1 201923.1       0
```

## Interest and investments

``` r

interest_value(100000, rate = 10, years = 3, type = "compound")
#>   id interest  value
#> 1  1    33100 133100
lumpsum_value(100000, rate = 12, years = 5)
#>   id     gain    value
#> 1  1 76234.17 176234.2
sip <- sip_value(10000, rate = 12, years = 10)
sip
#>   id invested    gain   value
#> 1  1  1200000 1123391 2323391
cagr(100000, end_value = 200000, years = 5)
#>   id     cagr
#> 1  1 14.86984
```

``` r

plot(sip)
```

![](getting-started_files/figure-html/unnamed-chunk-12-1.png)

## For apps and other tools

[`calculator_registry()`](https://poduval.github.io/arthacalc/reference/calculator_registry.md)
describes every calculator (inputs, labels, defaults and output columns)
as plain data, so a front end can build its forms from one list. Row
checks such as
[`check_tax_rows()`](https://poduval.github.io/arthacalc/reference/check_tax_rows.md)
find the rows a calculator would reject, so the others can still be
worked out.

``` r

names(calculator_registry())
#>  [1] "tax"            "regimes"        "gst"            "hra"           
#>  [5] "gratuity"       "house_property" "late_filing"    "loan"          
#>  [9] "interest"       "lumpsum"        "sip"            "cagr"
check_tax_rows(data.frame(id = 1:2, annual_income = c(1000000, -5)))
#> $good
#>   id annual_income
#> 1  1         1e+06
#> 
#> $errors
#>   row        column      reason
#> 1   2 annual_income is negative
```

## Where to go next

- The [reference
  page](https://poduval.github.io/arthacalc/reference/index.md) lists
  every function with examples.
- Each calculator has a concept note with its rules and sources, in
  `dev/docs/` on [GitHub](https://github.com/Poduval/arthacalc).
