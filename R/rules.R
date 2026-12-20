globalVariables(c(
  "tax_slabs",
  "tax_surcharges",
  "tax_limits",
  "tax_senior_slabs",
  "gst_rates",
  "hra_limits",
  "gratuity_limits",
  "house_property_limits",
  "late_filing_limits"
))

# Reading the rule tables (see `data.R`): only what every calculator shares.
# A calculator's own rule readers live in its `R/<name>.R`.

#' Rules in force on a date
#' @description rows of a rule table in force on `as_on`. Where a rule was
#' corrected, the rows with the latest `recorded_on` win: a correction to slabs
#' or surcharges restates every band of that regime.
#' @param table a rule table with `effective_from`, `effective_to` and
#'   `recorded_on` columns
#' @param as_on a single `Date`
#' @return the matching rows of `table`
#' @keywords internal
#'
rule_lookup <- function(table, as_on) {
  in_force <- table$effective_from <= as_on &
    (is.na(table$effective_to) | table$effective_to >= as_on)
  d <- table[in_force, ]
  if (nrow(d) == 0) {
    return(d)
  }
  keys <- intersect(c("rule", "regime", "age_from", "rate"), names(d))
  recorded <- as.numeric(d$recorded_on)
  # the latest `recorded_on` of each rule, from one sort: no grouping machinery
  label <- do.call(paste, c(unname(as.list(d[keys])), sep = "\r"))
  group <- match(label, label)
  by_group <- order(group, recorded)
  last <- !duplicated(group[by_group], fromLast = TRUE)
  latest <- numeric(length(recorded))
  latest[group[by_group][last]] <- recorded[by_group][last]
  d[recorded == latest[group], ]
}

# What is worked out from the rule tables stays the same while the package is
# loaded, so it is worked out once (see `remembered()`).
rule_cache <- new.env(parent = emptyenv())

#' Keep a result that cannot change while the package is loaded
#' @description the rule tables are fixed data, so what is worked out from them
#' for one regime and year need not be worked out again on every call
#' @param key a single string naming the result
#' @param compute a function of no arguments, called on the first request
#' @return what `compute()` returned the first time
#' @keywords internal
#' @noRd
remembered <- function(key, compute) {
  found <- rule_cache[[key]]
  if (is.null(found)) {
    found <- compute()
    rule_cache[[key]] <- found
  }
  found
}

#' Version of the rule data
#' @description the day the latest rule row of any calculator was recorded, so
#' that a run can say which rules it used and a rerun can tell if they moved
#' @return a character date, such as `"2026-12-11"`
#' @examples
#' rule_version()
#'
#' @export
#'
rule_version <- function() {
  tables <- list(
    tax_slabs,
    tax_surcharges,
    tax_limits,
    tax_senior_slabs,
    gst_rates,
    hra_limits,
    gratuity_limits,
    house_property_limits,
    late_filing_limits
  )
  as.character(max(do.call(c, lapply(tables, function(t) t$recorded_on))))
}

#' Default for a missing value
#'
#' @description base R has this only from 4.4
#' @param x,y values
#' @return `x`, or `y` where `x` is `NULL`
#' @name null_default
#' @keywords internal
#' @noRd
`%||%` <- function(x, y) if (is.null(x)) y else x
