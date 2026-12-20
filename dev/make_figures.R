# Draws the pictures used in the README from the package's own results.
# Run from the package root: Rscript dev/make_figures.R
# Needs devtools and ggplot2 (not package dependencies).

devtools::load_all(quiet = TRUE)
library(ggplot2)

income <- seq(5, 30, by = 0.5) * 1e5
tax <- rbind(
  data.frame(
    income = income,
    tax = tax_payable(income, tax_regime = "new")$tax_value,
    regime = "New regime"
  ),
  data.frame(
    income = income,
    tax = tax_payable(income, tax_regime = "old")$tax_value,
    regime = "Old regime (no investments)"
  )
)

chart <- ggplot(tax, aes(income / 1e5, tax / 1e5, colour = regime)) +
  geom_line(linewidth = 1.2) +
  scale_colour_manual(values = c("#1E88E5", "#FB8C00")) +
  scale_x_continuous(breaks = seq(5, 30, by = 5)) +
  labs(
    title = "How much tax would you pay? (FY 2026-27)",
    subtitle = "Salaried person below 60, calculated with tax_payable()",
    x = "Yearly income (Rs lakh)",
    y = "Tax (Rs lakh)",
    colour = NULL
  ) +
  theme_minimal(base_size = 13) +
  theme(
    legend.position = "bottom",
    plot.background = element_rect(fill = "white", colour = NA)
  )

ggsave(
  "man/figures/regime-comparison.png",
  chart,
  width = 8,
  height = 4.5,
  dpi = 150
)

# What Rs 10,000 a month grows to at 12% a year, against the money put in,
# from sip_value().
years <- 1:20
sip <- sip_value(rep(10000, length(years)), rate = 12, years = years)
growth <- rbind(
  data.frame(years = years, value = sip$value, kind = "Value of the SIP"),
  data.frame(years = years, value = sip$invested, kind = "Money you put in")
)

chart <- ggplot(growth, aes(years, value / 1e5, colour = kind)) +
  geom_line(linewidth = 1.2) +
  scale_colour_manual(values = c("#FB8C00", "#43A047")) +
  labs(
    title = "Rs 10,000 a month at 12% a year",
    subtitle = "An illustration with sip_value(), not a promise",
    x = "Years",
    y = "Rs lakh",
    colour = NULL
  ) +
  theme_minimal(base_size = 13) +
  theme(
    legend.position = "bottom",
    plot.background = element_rect(fill = "white", colour = NA)
  )

ggsave(
  "man/figures/investment-growth.png",
  chart,
  width = 8,
  height = 4.5,
  dpi = 150
)
