# Package index

## Overview

- [`arthacalc`](https://poduval.github.io/arthacalc/reference/arthacalc-package.md)
  [`arthacalc-package`](https://poduval.github.io/arthacalc/reference/arthacalc-package.md)
  : arthacalc: simple financial calculators for India

## Calculator registry

A plain description of every calculator, for apps and other tools.

- [`calculator_registry()`](https://poduval.github.io/arthacalc/reference/calculator_registry.md)
  : Describe the calculators

## Rules

The years and the version of the rule data.

- [`supported_years()`](https://poduval.github.io/arthacalc/reference/supported_years.md)
  : Financial years with tax rules
- [`rule_version()`](https://poduval.github.io/arthacalc/reference/rule_version.md)
  : Version of the rule data

## Income tax

Income tax calculation (old vs new regime).

- [`tax_payable()`](https://poduval.github.io/arthacalc/reference/tax_payable.md)
  : Method to calculate final payable tax
- [`compare_regimes()`](https://poduval.github.io/arthacalc/reference/compare_regimes.md)
  : Compare the old and new tax regimes

## Income tax: checks and working

Check rows, get a file template, and see how a figure was reached.

- [`check_tax_rows()`](https://poduval.github.io/arthacalc/reference/check_tax_rows.md)
  : Check tax input row by row
- [`tax_template()`](https://poduval.github.io/arthacalc/reference/tax_template.md)
  : Columns of a tax file
- [`tax_breakdown()`](https://poduval.github.io/arthacalc/reference/tax_breakdown.md)
  : Working of a tax result, step by step
- [`tax_waterfall()`](https://poduval.github.io/arthacalc/reference/tax_waterfall.md)
  : Bars of a waterfall from income to take-home
- [`tax_curve()`](https://poduval.github.io/arthacalc/reference/tax_curve.md)
  : Tax over a range of incomes
- [`tax_rates_used()`](https://poduval.github.io/arthacalc/reference/tax_rates_used.md)
  : Rules used by a tax result, with their sources
- [`tax_deduction_limits()`](https://poduval.github.io/arthacalc/reference/tax_deduction_limits.md)
  : Deductions open to an old regime taxpayer
- [`tax_deduction_use()`](https://poduval.github.io/arthacalc/reference/tax_deduction_use.md)
  : How much of each deduction limit is used
- [`better_regime()`](https://poduval.github.io/arthacalc/reference/better_regime.md)
  : Which regime has the lower tax
- [`break_even_deduction()`](https://poduval.github.io/arthacalc/reference/break_even_deduction.md)
  : Deductions at which the old regime matches a tax

## Income tax: overview and planning

Figures, insights and what-if tables for many people or many years.

- [`tax_indicators()`](https://poduval.github.io/arthacalc/reference/tax_indicators.md)
  : Headline figures of a tax result
- [`tax_insights()`](https://poduval.github.io/arthacalc/reference/tax_insights.md)
  : Things worth noticing in a set of taxpayers
- [`tax_by()`](https://poduval.github.io/arthacalc/reference/tax_by.md)
  : Tax totals by regime or surcharge band
- [`tax_by_income_band()`](https://poduval.github.io/arthacalc/reference/tax_by_income_band.md)
  : Tax by income band
- [`tax_income_band()`](https://poduval.github.io/arthacalc/reference/tax_income_band.md)
  : Income band of each income
- [`tax_surcharge_band()`](https://poduval.github.io/arthacalc/reference/tax_surcharge_band.md)
  : Surcharge band of each taxpayer
- [`tax_effective_rate()`](https://poduval.github.io/arthacalc/reference/tax_effective_rate.md)
  : Tax as a share of income
- [`tax_top_slab_rate()`](https://poduval.github.io/arthacalc/reference/tax_top_slab_rate.md)
  : Highest slab rate reached
- [`tax_history_totals()`](https://poduval.github.io/arthacalc/reference/tax_history_totals.md)
  : Tax totals by year and source
- [`tax_by_year_sensitivity()`](https://poduval.github.io/arthacalc/reference/tax_by_year_sensitivity.md)
  : The same pay under each year's rules
- [`income_for_target()`](https://poduval.github.io/arthacalc/reference/income_for_target.md)
  : Income that gives a target
- [`relief_points()`](https://poduval.github.io/arthacalc/reference/relief_points.md)
  : Incomes where the tax changes character
- [`tax_projection()`](https://poduval.github.io/arthacalc/reference/tax_projection.md)
  : Tax for the years ahead

## HRA exemption

The tax free part of House Rent Allowance (old regime).

- [`hra_exemption()`](https://poduval.github.io/arthacalc/reference/hra_exemption.md)
  : HRA exemption calculator
- [`hra_cities()`](https://poduval.github.io/arthacalc/reference/hra_cities.md)
  : Cities with their own HRA share
- [`hra_rates_used()`](https://poduval.github.io/arthacalc/reference/hra_rates_used.md)
  : HRA rules used by a result, with their sources

## GST

Add GST to a price or extract it from an inclusive price.

- [`gst_calculator()`](https://poduval.github.io/arthacalc/reference/gst_calculator.md)
  : GST calculator
- [`check_gst_rows()`](https://poduval.github.io/arthacalc/reference/check_gst_rows.md)
  : Check GST input row by row
- [`gst_template()`](https://poduval.github.io/arthacalc/reference/gst_template.md)
  : Columns of a GST file
- [`gst_rates_used()`](https://poduval.github.io/arthacalc/reference/gst_rates_used.md)
  : GST rates used by a result, with their sources
- [`gst_indicators()`](https://poduval.github.io/arthacalc/reference/gst_indicators.md)
  : Headline figures of a GST result
- [`gst_insights()`](https://poduval.github.io/arthacalc/reference/gst_insights.md)
  : Things worth noticing in a set of invoices
- [`gst_by()`](https://poduval.github.io/arthacalc/reference/gst_by.md)
  : GST totals by one grouping

## Loan scheduler

EMI, prepayment and repayment schedule.

- [`loan_schedular()`](https://poduval.github.io/arthacalc/reference/loan_schedular.md)
  : Loan scheduler
- [`schedule()`](https://poduval.github.io/arthacalc/reference/schedule.md)
  : Repayment schedule

## House property income

Income or loss from a property.

- [`house_property_income()`](https://poduval.github.io/arthacalc/reference/house_property_income.md)
  : Income from house property
- [`house_property_rates_used()`](https://poduval.github.io/arthacalc/reference/house_property_rates_used.md)
  : House property rules used by a result, with their sources

## Late filing cost

Late fee and interest on a late return.

- [`late_filing_cost()`](https://poduval.github.io/arthacalc/reference/late_filing_cost.md)
  : Cost of filing a return late
- [`late_filing_rates_used()`](https://poduval.github.io/arthacalc/reference/late_filing_rates_used.md)
  : Late filing rules used by a result, with their sources

## Gratuity

Gratuity and its tax exemption.

- [`gratuity_payable()`](https://poduval.github.io/arthacalc/reference/gratuity_payable.md)
  : Gratuity and its tax exemption
- [`gratuity_rates_used()`](https://poduval.github.io/arthacalc/reference/gratuity_rates_used.md)
  : Gratuity rules used by a result, with their sources

## Interest

Simple and compound interest.

- [`interest_value()`](https://poduval.github.io/arthacalc/reference/interest_value.md)
  : Simple and compound interest

## One-time investment

Value of a one-time investment.

- [`lumpsum_value()`](https://poduval.github.io/arthacalc/reference/lumpsum_value.md)
  : Value of a one-time investment

## Monthly investment

Value of a monthly investment (SIP).

- [`sip_value()`](https://poduval.github.io/arthacalc/reference/sip_value.md)
  : Value of a monthly investment (SIP)

## Growth rate

Compound annual growth rate.

- [`cagr()`](https://poduval.github.io/arthacalc/reference/cagr.md) :
  Compound annual growth rate
