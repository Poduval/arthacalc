#' arthacalc: simple financial calculators for India
#'
#' A growing collection of easy to use financial calculators for India. Each
#' calculator takes either a plain value or a data frame (for many people at
#' once) and returns a transparent, step-by-step result.
#'
#' @section Calculators:
#' * [tax_payable()]: income tax under the old and new regimes.
#'
#' * [compare_regimes()]: which regime is cheaper, and the break-even
#'   deduction.
#'
#' * [hra_exemption()]: the tax free part of House Rent Allowance.
#'
#' * [gst_calculator()]: add GST to a price or extract it from an inclusive
#'   price.
#'
#' * [loan_schedular()]: EMI, prepayment and repayment schedule.
#'
#' * [house_property_income()]: income or loss from a property.
#'
#' * [late_filing_cost()]: late fee and interest on a late return.
#'
#' * [gratuity_payable()]: gratuity and its tax exemption.
#'
#' * [interest_value()]: simple and compound interest.
#'
#' * [lumpsum_value()]: value of a one-time investment.
#'
#' * [sip_value()]: value of a monthly investment (SIP).
#'
#' * [cagr()]: compound annual growth rate.
#'
#' @section For apps and other tools:
#' [calculator_registry()] describes every calculator as plain data. Row checks
#' such as [check_tax_rows()], file templates such as [tax_template()], and the
#' working and overview functions give a front end everything it shows. The
#' functions are listed on the reference page.
#'
#' Advance tax and capital gains are planned.
#'
#' @keywords internal
"_PACKAGE"
