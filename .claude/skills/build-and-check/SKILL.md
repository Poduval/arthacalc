---
name: build-and-check
description: Regenerate docs and run R CMD check, build, or install for arthacalc. Use after any change to R/ code or roxygen comments.
---

# Build and check

For every check in one go, run `sh dev/scripts/check_all.sh` (format, document, tests, R CMD check, pkgdown); it stops at the first failure. The steps below are for running one part on its own.

Run from the repo root (use `Rscript -e`):

1. `Rscript -e 'devtools::document()'` — regenerates `man/` and `NAMESPACE`. Review the diff; these are generated, never hand-edit.
2. `Rscript -e 'devtools::check(manual = FALSE)'` — report ERRORs/WARNINGs/NOTEs verbatim. A clean run has 0 errors, 0 warnings and 0 notes.
3. Optional: `mkdir -p dev/release; Rscript -e 'devtools::build(path = "dev/release")'`, `devtools::install()`.

The package already exists; there is no scaffold script to run. Don't build/install without being asked.
