# Planning functions. FY 2026 new regime, 15 lakh: taxable 14,25,000, slabs
# 20,000 + 40,000 + 33,750 = 93,750, with 4% cess 97,500.
entry <- data.frame(id = 1, annual_income = 1500000, tax_regime = "new")

test_that("tax_history runs one entry under each year's own rules", {
  h <- tax_history(entry, 2023:2026)
  expect_equal(h$financial_year, 2023:2026)
  # 2023: standard deduction 50,000, slabs 15,000 + 30,000 + 45,000 + 50,000
  # (to 14.5 lakh) = 1,40,000, cess 1,45,600
  # 2024: taxable 14,25,000, 20,000 + 30,000 + 30,000 + 45,000 = 1,25,000,
  # cess 1,30,000
  expect_equal(h$tax_value, c(145600, 130000, 97500, 97500))
  expect_equal(h$take_home, 1500000 - h$tax_value)
  expect_equal(h$effective_rate, h$tax_value / 1500000)
  expect_equal(h$taxable_amount, c(1450000, 1425000, 1425000, 1425000))
  # an unsupported year is an error
  expect_error(tax_history(entry, 2010), "2010")
  expect_error(tax_history(rbind(entry, entry), 2025), "one row")
})

test_that("tax_history_totals adds up by year and source", {
  history <- data.frame(
    financial_year = c(2025, 2025, 2026, 2026, 2026),
    source = c("Salary", "Rent", "Salary", "Salary", "Rent"),
    annual_income = c(1000, 500, 2000, 1000, 400),
    tax_value = c(100, 0, 300, 100, 20)
  )
  by_year <- tax_history_totals(history, "financial_year")
  expect_equal(by_year$financial_year, c(2025, 2026))
  expect_equal(by_year$entries, c(2L, 3L))
  expect_equal(by_year$annual_income, c(1500, 3400))
  expect_equal(by_year$tax_value, c(100, 420))
  expect_equal(by_year$take_home, c(1400, 2980))
  expect_equal(by_year$effective_rate, c(100 / 1500, 420 / 3400))
  both <- tax_history_totals(history)
  expect_equal(nrow(both), 4)
  expect_equal(both$source, c("Rent", "Salary", "Rent", "Salary"))
  expect_equal(both$tax_value, c(0, 100, 20, 400))
  expect_equal(nrow(tax_history_totals(history[0, ], "financial_year")), 0)
})

test_that("the change in tax is split into rules and pay", {
  paid <- data.frame(
    financial_year = 2023:2026,
    tax_value = c(100000, 120000, 150000, 97500)
  )
  s <- tax_by_year_sensitivity(entry, 2023:2026, actual = paid)
  # the same 15 lakh pays 145,600, 130,000, 97,500 and 97,500
  expect_equal(s$tax_same_pay, c(145600, 130000, 97500, 97500))
  expect_equal(s$change_rules, c(NA, -15600, -32500, 0))
  expect_equal(s$change_total, c(NA, 20000, 30000, -52500))
  # what is not the rules is pay: total less rules
  expect_equal(s$change_pay, c(NA, 35600, 62500, -52500))
  expect_equal(s$change_total, s$change_rules + s$change_pay)
  # the old regime on 15 lakh with no deductions pays 2,57,400 in every year
  expect_equal(s$tax_old, rep(257400, 4))
  expect_equal(s$tax_new, s$tax_same_pay)
  expect_equal(s$better_regime, rep("new", 4))
  # years out of order, and no actual figures
  s <- tax_by_year_sensitivity(entry, c(2026, 2025))
  expect_equal(s$financial_year, c(2025, 2026))
  expect_false("tax_actual" %in% names(s))
})

test_that("income_for_target inverts tax_payable", {
  tax_at <- function(income, regime = "new") {
    tax_payable(data.frame(
      id = 1,
      annual_income = income,
      tax_regime = regime
    ))$tax_value
  }
  # tax paid: 97,500 is the tax on 15 lakh
  r <- income_for_target(97500, "tax", current_income = 1000000)
  expect_equal(tax_at(r$annual_income), r$tax_value)
  expect_gte(r$tax_value, 97500)
  expect_lt(tax_at(r$annual_income - 1), 97500)
  expect_equal(r$annual_income, 1500000, tolerance = 1e-5)
  expect_equal(r$gap, r$annual_income - 1000000)

  # take-home: the smallest income that keeps 14,02,500 is about 15 lakh
  r <- income_for_target(1402500, "take_home")
  expect_gte(r$take_home, 1402500)
  expect_lt(r$annual_income - 1 - tax_at(r$annual_income - 1), 1402500)
  expect_equal(r$annual_income, 1500000, tolerance = 1e-5)
  expect_true(is.na(r$gap))

  # a tax rate of 20%: at 41,08,929 the tax is 8,21,786 (taxable 40,33,929:
  # 790,178.7 of slab tax, with cess)
  r <- income_for_target(0.2, "tax_rate")
  expect_equal(r$annual_income, 4108929)
  expect_gte(r$effective_rate, 0.2)
  expect_lt(tax_at(r$annual_income - 1) / (r$annual_income - 1), 0.2)

  # a target met by no tax at all gives the lowest income, and the old
  # regime is read with its deductions
  expect_equal(income_for_target(0, "tax")$annual_income, 0)
  old <- income_for_target(
    100000,
    "tax",
    tax_regime = "old",
    other = data.frame(declared_80C = 150000)
  )
  expect_gte(old$tax_value, 100000)
  expect_error(income_for_target(-1), "one number")
  expect_error(income_for_target(1, "tax_rate"), "below 1")
  expect_error(income_for_target(1e12, "tax"), "100 crore")
})

test_that("relief_points finds the rebate, surcharge and regime points", {
  p <- relief_points(2026, "new", income = 1500000)
  expect_equal(p$kind, c("rebate", "surcharge", "surcharge", "surcharge"))
  # rebate: relief keeps tax to the income above 12 lakh taxable until
  # 60,000 + 15% of the excess equals the excess: 70,588.2 above 12 lakh,
  # plus the 75,000 standard deduction
  expect_equal(p$income[1], 1345589)
  # surcharge starts when taxable income passes 50 lakh, 1 crore, 2 crore
  expect_equal(p$income[2:4], c(5075001, 10075001, 20075001))
  expect_equal(p$distance, p$income - 1500000)
  expect_equal(p$point[2], "Surcharge of 10% starts")

  # old regime: 87A limit is 5 lakh taxable; deductions of 1,75,000 and the
  # 50,000 standard deduction move every point up by 2,25,000
  old <- relief_points(
    2026,
    "old",
    other = data.frame(declared_80C = 150000, declared_80D = 25000)
  )
  expect_equal(old$income[old$kind == "surcharge"][1], 5225001)
  expect_true(all(is.na(old$distance)))
  expect_equal(old$income, sort(old$income))

  # at a regime point the cheaper regime changes: the sign of the gap flips.
  # FY 2023 with 2,75,000 of deductions: the old regime wins at 10 lakh (it
  # needs 2,50,000 there) and loses at 15 lakh (it needs 3,58,334).
  deductions <- data.frame(
    declared_80C = 150000,
    declared_80D = 25000,
    declared_NPS = 50000,
    declared_24B = 50000
  )
  gap <- function(income) {
    both <- compare_regimes(cbind(
      data.frame(id = 1, annual_income = income, financial_year = 2023),
      deductions
    ))
    both$tax_new - both$tax_old
  }
  big <- relief_points(2023, "new", other = deductions)
  regime <- big$income[big$kind == "regime"]
  expect_gte(length(regime), 1)
  for (income in regime) {
    expect_false(sign(gap(income - 1)) == sign(gap(income)))
  }
})

test_that("tax_projection grows income and deductions with an explicit rules year", {
  x <- data.frame(
    id = 1,
    annual_income = 1500000,
    tax_regime = "new",
    financial_year = 2026,
    declared_80C = 100000
  )
  p <- tax_projection(x, 3, income_growth = 0.05, investment_growth = 0.1)
  expect_equal(p$year, 2026:2029)
  expect_equal(p$rules_year, rep(2026, 4))
  expect_equal(p$annual_income, 1500000 * 1.05^(0:3))
  expect_equal(p$investments, 100000 * 1.1^(0:3))
  # year 0: 97,500. Year 1: 15,75,000, taxable 15,00,000: 20,000 + 40,000 +
  # 45,000 = 1,05,000, cess 1,09,200
  expect_equal(p$tax_value[1:2], c(97500, 109200))
  expect_equal(p$take_home, p$annual_income - p$tax_value)
  expect_equal(p$total_tax, cumsum(p$tax_value))

  # no growth: every year the same; rules year of an earlier year is used
  flat <- tax_projection(x, 2, rules_year = 2024)
  expect_equal(flat$tax_value, rep(130000, 3))
  expect_equal(flat$year, 2026:2028)
  expect_equal(flat$rules_year, rep(2024, 3))
  expect_error(tax_projection(x, 2, rules_year = 2010), "2010")
  expect_error(tax_projection(x, 2, income_growth = -1), "above -1")
  expect_error(tax_projection(x, 1.5), "whole number")
})

test_that("tax_curve gives the tax on each further rupee", {
  curve <- tax_curve(1500000, points = 3)
  # incomes 0, 1,500,000 and 3,000,000; the last point repeats the step before
  expect_equal(curve$annual_income, c(0, 1500000, 3000000))
  expect_equal(
    curve$marginal_rate[1],
    97500 / 1500000
  )
  expect_equal(curve$marginal_rate[3], curve$marginal_rate[2])
  expect_equal(
    curve$marginal_rate[2],
    (curve$tax_value[3] - curve$tax_value[2]) / 1500000
  )
})
