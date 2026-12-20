# The shared fixtures (inst/fixtures/contract_cases.csv) hold hand-computed
# cases in a language-neutral form. Any other front end, such as the app or an
# API, runs the same file and must reach the same numbers.

test_that("the shared fixtures give the hand-computed figures", {
  cases <- utils::read.csv(
    system.file("fixtures", "contract_cases.csv", package = "arthacalc"),
    stringsAsFactors = FALSE
  )
  expect_gt(nrow(cases), 0)
  for (i in seq_len(nrow(cases))) {
    args <- jsonlite::fromJSON(cases$inputs[i])
    result <- do.call(cases$calculator[i], args)
    expect_equal(
      result[[cases$output[i]]],
      cases$expected[i],
      tolerance = cases$tolerance[i] / max(abs(cases$expected[i]), 1),
      label = cases$case[i]
    )
  }
})

test_that("every calculator is in the registry and runs on its defaults", {
  registry <- calculator_registry()
  expect_equal(anyDuplicated(names(registry)), 0)
  for (entry in registry) {
    expect_true(exists(entry$fn, mode = "function"), info = entry$id)
    expect_equal(entry$call, paste0(entry$fn, "()"))
    if (is.null(entry$outputs)) {
      next
    }
    values <- lapply(entry$inputs, function(input) {
      if (identical(input$default, "today")) {
        return(as.character(Sys.Date()))
      }
      if (isTRUE(input$numeric)) {
        return(as.numeric(input$default))
      }
      input$default
    })
    result <- do.call(entry$fn, values)
    for (output in entry$outputs) {
      expect_true(output$column %in% names(result), info = entry$id)
      expect_true(
        output$format %in%
          c("rupees", "percent", "percent_points", "capitalise", "text")
      )
    }
  }
})

test_that("the registry holds plain data", {
  registry <- calculator_registry()
  expect_false(any(rapply(registry, is.function, how = "unlist")))
  # the same for every input: a type, a label and a default
  for (entry in registry) {
    for (input in entry$inputs) {
      expect_true(
        input$type %in% c("number", "select", "radio", "checkbox", "date")
      )
      expect_true(is.character(input$label) && length(input$label) == 1)
      expect_true("default" %in% names(input))
    }
  }
  expect_true(all(
    c(
      "tax",
      "gst",
      "hra",
      "gratuity",
      "house_property",
      "late_filing",
      "loan",
      "interest",
      "lumpsum",
      "sip",
      "cagr",
      "regimes"
    ) %in%
      names(registry)
  ))
})

test_that("the public support functions are exported", {
  exports <- getNamespaceExports("arthacalc")
  expect_true(all(
    c(
      "check_tax_rows",
      "tax_template",
      "supported_years",
      "calculator_registry"
    ) %in%
      exports
  ))
})

test_that("rule_version is the latest day a rule was recorded", {
  expect_match(rule_version(), "^\\d{4}-\\d{2}-\\d{2}$")
  expect_identical(
    rule_version(),
    as.character(max(
      tax_slabs$recorded_on,
      tax_surcharges$recorded_on,
      tax_limits$recorded_on,
      tax_senior_slabs$recorded_on,
      gst_rates$recorded_on,
      hra_limits$recorded_on,
      gratuity_limits$recorded_on,
      house_property_limits$recorded_on,
      late_filing_limits$recorded_on
    ))
  )
})
