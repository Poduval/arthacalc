# The calculator registry: one plain description of every calculator, from
# which an app, an API or any other front end builds its forms. It holds data
# only (text, numbers, lists), so it turns into JSON without loss.

#' Describe the calculators
#' @description A machine readable list of every calculator: its title, group,
#'   search words, the function to call, and the inputs and output columns a
#'   form needs. The same list serves an app, a web service or a test, so a new
#'   calculator is described once.
#'
#'   Each entry has `id`, `title`, `group`, `description`, `keywords` (more
#'   words to search by), `fn` (the exported function) and `call` (how it is
#'   typed in R). Every input is a list with `type` (`"number"`, `"select"`,
#'   `"radio"`, `"checkbox"` or `"date"`), `label`, `default` (`"today"` for a
#'   date that starts as today, `NA` for none), `choices` (a named vector for
#'   `"select"` and `"radio"`), `help`, `numeric` (`TRUE` where the choices are
#'   numbers) and `show`. `show` is `NULL` for an input that always applies, or
#'   a list of `input` and one of `equals`, `not_equals` or `greater_than`, which
#'   says when it applies. `limit_column` marks a tax deduction input that
#'   applies only where [tax_deduction_limits()] lists the column for the year
#'   and age. Entries with a plain form also have `outputs` (a list of
#'   `column`, `label` and `format`, which is one of `"rupees"`, `"percent"`,
#'   `"percent_points"`, `"capitalise"` or `"text"`) and a `note`. Income tax
#'   and GST have `inputs` for the columns of their data frame.
#' @return a list named by calculator `id`
#' @examples
#' reg <- calculator_registry()
#' names(reg)
#' reg$sip$inputs$rate$label
#' @export
#'
calculator_registry <- function() {
  years <- rev(supported_years())
  year_choices <- stats::setNames(
    as.character(years),
    paste0(years, "-", (years + 1) %% 100)
  )
  input <- function(
    type,
    label,
    default,
    help = NULL,
    choices = NULL,
    show = NULL,
    numeric = FALSE,
    limit_column = NULL
  ) {
    Filter(
      Negate(is.null),
      list(
        type = type,
        label = label,
        default = default,
        choices = choices,
        help = help,
        show = show,
        numeric = numeric,
        limit_column = limit_column
      )
    )
  }
  number <- function(label, default, help = NULL, show = NULL) {
    input("number", label, default, help, show = show)
  }
  rate <- function(label, default) {
    number(label, default, "A figure you assume. Returns are not fixed.")
  }
  year <- function(
    default = max(years),
    help = "The year the rules are taken from."
  ) {
    input(
      "select",
      "Financial year",
      as.character(default),
      help,
      choices = year_choices,
      numeric = TRUE
    )
  }
  out <- function(column, label, format = "rupees") {
    list(column = column, label = label, format = format)
  }
  entry <- function(
    id,
    title,
    group,
    description,
    keywords,
    fn,
    inputs = NULL,
    outputs = NULL,
    note = NULL
  ) {
    Filter(
      Negate(is.null),
      list(
        id = id,
        title = title,
        group = group,
        description = description,
        keywords = keywords,
        fn = fn,
        call = paste0(fn, "()"),
        inputs = inputs,
        outputs = outputs,
        note = note
      )
    )
  }
  illustration <- "An illustration at the return you assume, not a promise."
  limit_note <- "An estimate from the rules of the year chosen, not tax advice."
  deduction <- function(column, label) {
    input(
      "number",
      label,
      0,
      show = list(input = "tax_regime", not_equals = "new"),
      limit_column = column
    )
  }
  has_nps <- list(input = "declared_80CCD2", greater_than = 0)

  entries <- list(
    entry(
      "tax",
      "Income tax",
      "Tax",
      "Tax on a salary, old or new regime.",
      "slab rebate 87A surcharge cess 80C salary",
      "tax_payable",
      inputs = list(
        financial_year = input(
          "select",
          "Financial year",
          as.character(max(years)),
          choices = year_choices,
          numeric = TRUE
        ),
        tax_regime = input(
          "radio",
          "Regime",
          "new",
          choices = c("New" = "new", "Old" = "old", "Compare both" = "both")
        ),
        age = number("Age", 30),
        annual_income = number("Annual salary income", NA_real_),
        declared_NPS = deduction(
          "declared_NPS",
          "Own NPS contribution, 80CCD(1B)"
        ),
        declared_80C = deduction(
          "declared_80C",
          "Savings and investments, 80C"
        ),
        declared_80D = deduction("declared_80D", "Health insurance, 80D"),
        declared_24B = deduction("declared_24B", "Home loan interest, 24(b)"),
        declared_80TTA = deduction(
          "declared_80TTA",
          "Savings account interest, 80TTA"
        ),
        declared_80TTB = deduction(
          "declared_80TTB",
          "Deposit interest, 80TTB"
        ),
        declared_80CCD2 = number("Employer NPS contribution, 80CCD(2)", 0),
        basic_da = number("Basic salary plus DA", 0, show = has_nps),
        employer_type = input(
          "radio",
          "Employer",
          "other",
          choices = c(
            "Private or other" = "other",
            "Government" = "government"
          ),
          show = has_nps
        ),
        exempt_HRA = number(
          "Exempt HRA",
          0,
          show = list(input = "tax_regime", not_equals = "new")
        )
      )
    ),
    entry(
      "regimes",
      "Old or new regime",
      "Tax",
      "Which costs less, and by how much.",
      "compare break even",
      "compare_regimes",
      inputs = list(
        x = number(
          "Yearly income (\u20b9)",
          1500000,
          "Salary and other income before any deduction."
        ),
        financial_year = year()
      ),
      outputs = list(
        out("tax_new", "Tax, new regime"),
        out("tax_old", "Tax, old regime (no deductions)"),
        out("better_regime", "Costs less", "capitalise"),
        out("tax_saving", "You save"),
        out(
          "break_even_deduction",
          "Deductions that make the old regime equal"
        )
      ),
      note = "The old regime is worked out with no deduction; the last figure is what it would need to match the new regime. Income tax has the full wizard."
    ),
    entry(
      "gst",
      "GST",
      "Tax",
      "Add GST to a price, or take it out.",
      "CGST SGST IGST invoice",
      "gst_calculator",
      inputs = list(
        inclusive = input(
          "radio",
          "Is GST already in the price?",
          "no",
          choices = c("No, add GST" = "no", "Yes, take it out" = "yes")
        ),
        supply_type = input(
          "radio",
          "Where is the sale?",
          "intra",
          choices = c("Within a state" = "intra", "Between states" = "inter")
        ),
        amount = number("Amount", NA_real_),
        rate = number("GST rate (%)", 18),
        invoice_date = input("date", "Invoice date", "today"),
        round_tax = input("checkbox", "Round each tax to the rupee", FALSE)
      )
    ),
    entry(
      "hra",
      "HRA exemption",
      "Salary",
      "The tax free part of rent allowance.",
      "rent house city",
      "hra_exemption",
      inputs = list(
        x = number(
          "Basic salary and DA (\u20b9 a year)",
          600000,
          "Basic pay plus dearness allowance for the year, without other allowances."
        ),
        hra_received = number(
          "HRA received (\u20b9 a year)",
          240000,
          "The house rent allowance your employer pays."
        ),
        rent_paid = number(
          "Rent paid (\u20b9 a year)",
          300000,
          "What you pay your landlord in the year."
        ),
        city = input(
          "select",
          "City of the rented home",
          "Other",
          "Listed cities get 50% of salary; other places 40%.",
          choices = c(hra_cities(), "Another city" = "Other")
        ),
        financial_year = year()
      ),
      outputs = list(
        out("exempt_HRA", "Tax free HRA"),
        out("taxable_HRA", "HRA you pay tax on"),
        out("salary_share", "Share of salary allowed for the city", "percent")
      ),
      note = "The least of HRA received, rent above 10% of salary, and the city's share of salary. It applies to the old regime only."
    ),
    entry(
      "gratuity",
      "Gratuity",
      "Salary",
      "What you get, and how much is tax free.",
      "retirement resignation service",
      "gratuity_payable",
      inputs = list(
        x = number(
          "Last monthly pay, basic and DA (\u20b9)",
          50000,
          "If your employer is not covered by the Act, the average of the last 10 months."
        ),
        years = number(
          "Years of service",
          12,
          "A part year above six months counts as a year, if covered."
        ),
        covered = input(
          "checkbox",
          "Covered by the Payment of Gratuity Act",
          TRUE,
          "Most private employers with ten or more staff are."
        ),
        government = input(
          "checkbox",
          "Government employee",
          FALSE,
          "All the gratuity of a government employee is tax free."
        ),
        financial_year = year()
      ),
      outputs = list(
        out("payable", "Gratuity due"),
        out("exempt", "Tax free"),
        out("taxable", "Taxable")
      ),
      note = "Whether you have served long enough (usually five years) is not checked."
    ),
    entry(
      "house_property",
      "House property income",
      "Property and filing",
      "Income or loss from a house you own.",
      "rent home loan interest let out",
      "house_property_income",
      inputs = list(
        x = number(
          "Rent for the year (\u20b9)",
          300000,
          "Enter 0 for a home you live in."
        ),
        municipal_tax = number(
          "Municipal tax paid (\u20b9)",
          0,
          "Taken off the rent when the home is let out."
        ),
        loan_interest = number(
          "Home loan interest (\u20b9)",
          0,
          "Interest paid in the year."
        ),
        use = input(
          "select",
          "How the home is used",
          "let_out",
          "A self occupied home has no rent income.",
          choices = c("Let out" = "let_out", "Self occupied" = "self_occupied")
        ),
        tax_regime = input(
          "select",
          "Regime",
          "new",
          "Loss from a home, and interest on a home you live in, count in the old regime only.",
          choices = c(New = "new", Old = "old")
        ),
        financial_year = year()
      ),
      outputs = list(
        out("net_annual_value", "Rent after municipal tax"),
        out("standard_deduction", "Standard deduction"),
        out("interest_allowed", "Interest allowed"),
        out("income_from_property", "Income (a loss is negative)"),
        out("loss_set_off", "Loss set off against other income"),
        out("loss_carried_forward", "Loss carried forward")
      ),
      note = limit_note
    ),
    entry(
      "late_filing",
      "Late filing cost",
      "Property and filing",
      "Fee and interest on a late return.",
      "penalty return due date",
      "late_filing_cost",
      inputs = list(
        x = number(
          "Total income (\u20b9)",
          2000000,
          "The income of the return, which sets the fee."
        ),
        tax_unpaid = number(
          "Tax still unpaid (\u20b9)",
          50000,
          "Tax due when the return is filed, after what was paid."
        ),
        filing_date = input(
          "date",
          "Date of filing",
          "today",
          "The day the return is, or will be, filed."
        ),
        financial_year = year(2025, "The year the income was earned in.")
      ),
      outputs = list(
        out("due_date", "Due date", "text"),
        out("months_late", "Months late", "text"),
        out("late_fee", "Late fee"),
        out("interest", "Interest"),
        out("total_cost", "Total cost")
      ),
      note = limit_note
    ),
    entry(
      "loan",
      "Loan scheduler",
      "Loans",
      "Instalment, prepayments and schedule.",
      "EMI home car amortisation",
      "loan_schedular",
      inputs = list(
        x = number("Loan amount (\u20b9)", 5000000, "The amount borrowed."),
        annual_rate = number(
          "Yearly interest rate (%)",
          8.5,
          "The rate you were offered."
        ),
        months = number("Months to repay", 240, "20 years is 240 months.")
      ),
      outputs = list(
        out("emi", "Monthly instalment"),
        out("total_interest", "Interest over the loan"),
        out("total_paid", "Total paid back")
      ),
      note = "A fixed rate for the whole loan. Prepayments and start dates are in the R function."
    ),
    entry(
      "interest",
      "Interest",
      "Savings and returns",
      "Simple or compound interest.",
      "deposit principal",
      "interest_value",
      inputs = list(
        x = number("Amount (\u20b9)", 100000, "The amount lent or invested."),
        rate = number("Yearly rate (%)", 10, "The rate you were offered."),
        years = number("Years", 3, "How long the money is lent for."),
        type = input(
          "select",
          "Type",
          "simple",
          "Compound interest also earns interest on earlier interest.",
          choices = c(Simple = "simple", Compound = "compound")
        ),
        per_year = input(
          "select",
          "Interest is added",
          "1",
          "The more often it is added, the more it earns.",
          choices = c(
            Yearly = "1",
            "Half-yearly" = "2",
            Quarterly = "4",
            Monthly = "12"
          ),
          show = list(input = "type", equals = "compound"),
          numeric = TRUE
        )
      ),
      outputs = list(
        out("value", "Amount at the end"),
        out("interest", "Interest")
      ),
      note = "Worked at the rate you entered, before any tax."
    ),
    entry(
      "lumpsum",
      "One-time investment",
      "Savings and returns",
      "What a single amount grows to.",
      "lumpsum mutual fund future value",
      "lumpsum_value",
      inputs = list(
        x = number("Amount invested (\u20b9)", 100000, "Invested once."),
        rate = rate("Assumed yearly return (%)", 12),
        years = number("Years", 5, "How long the money stays in.")
      ),
      outputs = list(out("value", "Value at the end"), out("gain", "Gain")),
      note = illustration
    ),
    entry(
      "sip",
      "Monthly investment (SIP)",
      "Savings and returns",
      "What a monthly amount grows to.",
      "mutual fund future value",
      "sip_value",
      inputs = list(
        x = number(
          "Amount each month (\u20b9)",
          10000,
          "Invested at the start of every month."
        ),
        rate = rate("Assumed yearly return (%)", 12),
        years = number("Years", 10, "How long you keep investing.")
      ),
      outputs = list(
        out("value", "Value at the end"),
        out("invested", "Invested"),
        out("gain", "Gain")
      ),
      note = illustration
    ),
    entry(
      "cagr",
      "Growth rate (CAGR)",
      "Savings and returns",
      "Yearly growth between two values.",
      "return compound annual",
      "cagr",
      inputs = list(
        x = number("Value at the start (\u20b9)", 100000, "Where it began."),
        end_value = number(
          "Value at the end (\u20b9)",
          200000,
          "What it is worth now."
        ),
        years = number("Years between them", 5, "Part years are allowed.")
      ),
      outputs = list(out("cagr", "Growth a year", "percent_points")),
      note = "The steady yearly rate between the two values. Real growth varies."
    )
  )
  stats::setNames(entries, vapply(entries, `[[`, character(1), "id"))
}
