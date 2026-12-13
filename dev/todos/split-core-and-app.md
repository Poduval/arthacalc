# 🔀 Plan to split the core package from the app

Make the R package the open-source **calculation core** (submitted to CRAN) and move the Shiny app to its own private, commercial repository. Related plans: `shiny-app.md` (the app, now kept in the app repository) and [calculators.md](calculators.md) (the calculator list).

**Status:** draft 2, updated 13 December 2026. Draft 2 renames the existing repository in place (and rewrites its history to drop the app) instead of retiring it. **Done:** the GitHub repository is renamed to `arthacalc`; the app files, with their history, are in the private `arthasuite` repository (stage 3); `arthacalc` no longer holds them, either in the working tree or in the history of `main` (stage 4); `app()` and the app `Suggests` are gone, and `main` is pushed. **Not done:** the calculator registry and exported contract are not built, and the app does not load until they are. The unticked boxes in section 10 have not all been reviewed. No archive mirror is kept, by the maintainer's decision. Every decision marked **OPEN** is the maintainer's to make; do not decide it for them. This is a plan and not legal or financial advice.

## 📑 Contents

1. [Goal and why](#1--goal-and-why)
2. [Decisions](#2--decisions)
3. [Repositories](#3--repositories)
4. [Name](#4--name)
5. [Licence](#5--licence)
6. [Business model](#6--business-model)
7. [Technology](#7--technology)
8. [The contract between core and app](#8--the-contract-between-core-and-app)
9. [Avoiding double work](#9--avoiding-double-work)
10. [Roadmap and refactoring stages](#10--roadmap-and-refactoring-stages)
11. [R or Python for the core](#11--r-or-python-for-the-core)
12. [Risks](#12--risks)

## 1. 🎯 Goal and why

- **Core (public):** a perfected, open-source R package of financial calculators for India, submitted to CRAN. It is the single source of truth for every calculation and rule.
- **App (private, commercial):** a Shiny app used as a demo, then sold to clients or offered as a per-user subscription (model not decided).
- **Why split:**
  - The app has grown (wizards, bulk, jobs, portfolios, dashboard). Its size, `Suggests` weight and `callr` jobs do not suit a CRAN package.
  - Core and app have different release rhythms: rules change each Budget, the app changes with features.
  - A commercial app and an open-source core need different repositories, licences and visibility.
  - The core may later act alone as an API for other tools.
- **Reduce double work:** the app holds no logic; one change in the core reaches every consumer (section 9).

## 2. ✅ Decisions

Settled:

- Split into separate repositories; the core stays R.
- **The name is `arthacalc`** for the package and the repositories (section 4). **The commercial app is called ArthaSuite**, and its repositories are named `arthasuite`, `arthasuite-api` and `arthasuite-web`; only the open-source core keeps `arthacalc`. Domain and trademark checks remain in stage 0.
- **The existing repository is renamed in place** and becomes the public core. Its history is rewritten to remove the app, and the app moves to a new private repository. EasyCalculator is not deleted; it is renamed (section 3).
- Core goal is CRAN. App is a demo first, commercial later.
- Core is the only place for calculations, rules, row checks, working, rates used and overview figures. The app only shows them.
- The app uses released core versions only (a pinned tag before CRAN, the CRAN version after).
- No API and no accounts or billing until a paying client needs them.
- Shiny stays the app technology for now.

**OPEN** (decide in the stage named):

| Decision | Options | Decide in |
|---|---|---|
| Core licence | keep GPL (>= 2), or a permissive licence | stage 0 |
| How clients receive the app | hosted by the maintainer, or installable copies | stage 0 |
| Business model | per client, per seat, or API usage | stage 7 |
| Public frontend technology | keep Shiny, or API plus JS, or webR | after stage 7 |

## 3. 🗂️ Repositories

| Repository | Visibility | Contents | Needed |
|---|---|---|---|
| Core (`arthacalc`) | **public** | calculators, `schedule()`, rule data (`data-raw/`), registry, tests, vignettes, pkgdown site | now |
| App (`arthasuite`) | **private** | `app()` and all app screens, charts, reports, projects, jobs, guide, user manual, app scripts and skills | now |
| API (`arthasuite-api`) | private or public | thin `plumber` service over the core | only when a client needs integration |

- **EasyCalculator is renamed in place.** The `EasyCalculator` repository (`github.com/Poduval/EasyCalculator`) is renamed to `arthacalc` and becomes the public core; the package inside is renamed to match. GitHub redirects the old repository URL, `git clone` and issue links, and stars and watchers carry over. The old name no longer exists as a package.
- **The repository is PUBLIC on GitHub** (checked 12 December 2026), with a pkgdown site at `poduval.github.io/EasyCalculator`. Its history already contains the app source (`R/app*.R`, `inst/app/`, app skills, the user manual, the app plan), so **the app code is already visible to anyone**. A rename alone does not change that. The app must be removed from the **history**, not just from the files (stage 4).
- **The app moves to a new private repository** (`arthasuite`), created from a separate clone with `git filter-repo --path`, which keeps the app files' history (stage 3).
- **The core's history is rewritten** with `git filter-repo --invert-paths` to drop the app files from every commit, then force-pushed (stages 4 and 6). This is hard to undo, so it needs the mirror backup first and the maintainer's go-ahead.
- **What a rewrite cannot fix:** existing clones and forks keep the old history; GitHub may keep old commits reachable by SHA, and pull request refs (`refs/pull/*`) keep their commits, for a while. If that matters, ask GitHub support to purge cached objects (stage 8).
- **The pkgdown site URL changes** with the repository name. GitHub Pages does not redirect, so the old site address breaks unless a notice is left there.
- A public frontend (if ever built) would be a further repository.

## 4. 🏷️ Name

**Chosen: `arthacalc`** (12 December 2026), for the package, the repositories and the app. *Artha* is Sanskrit for wealth, purpose and meaning; the name is not tied to tax or to one calculator, and it suggests India without naming a country.

| Item | Name |
|---|---|
| R package (CRAN) | `arthacalc` |
| Public core repository | `arthacalc` (the existing repository, renamed in place) |
| App R package (private, not on CRAN) | `arthasuite` |
| Private app repository | `arthasuite` |
| API repository (later) | `arthasuite-api` |
| Web frontend repository (later, if built) | `arthasuite-web` |
| pkgdown site | `https://<account>.github.io/arthacalc/` |

**Availability, checked 12 December 2026** (a 404 on the registry page; this is not a legal clearance):

- CRAN: no `arthacalc` or `artha` package.
- PyPI and npm: `arthacalc` is free.
- GitHub: `Poduval/arthacalc` and an `arthacalc` account or organisation are free.
- Domains: `arthacalc.in` already resolves to an address (held or parked by someone); `arthacalc.com` and `.org` had no DNS record, which does not prove they are unregistered.
- A web search found nothing under this name.

**Still to do before the name is final** (stage 0):

- [ ] Check `arthacalc.com` and `arthacalc.in` at a registrar (WHOIS), and register the domain you will use.
- [ ] Search the IP India trademark register (finance and software classes) for *Artha* and *arthacalc*, since the app will be sold. *Artha* is a common word in Indian finance and wellness branding. A lawyer can do this cheaply; CRAN does not check trademarks.
- [ ] Create the GitHub organisation `arthacalc` (or decide to stay under the personal account) so the names are reserved before the history rewrite. If the repository moves to an organisation, GitHub redirects the old URLs as with a rename.
- [ ] Reserve `arthacalc` on PyPI and npm only if a Python or JS client is planned; otherwise skip.

**Notes**

- Non-Indian readers may say *artha* as "arth-a" (as in "arthritis"). Minor, but worth knowing for a product name.
- The `calc` suffix is descriptive and fine for a package. The hosted commercial product is branded separately as ArthaSuite (see "App product name" below).
- Name it before the split, at version 0.0.1 with few users. A name change after an API exists breaks every client.
- The rename touches `DESCRIPTION`, `NAMESPACE`, the roxygen docs, the README, `_pkgdown.yml`, tests, the agent guides and every URL that contains `EasyCalculator`. Follow the `sync-function-changes` skill. It happens in stage 5.
- Alternatives that were considered and not chosen: `indiacalc`, `rupeecalc` (India-specific), `fincalc`, `finkit` (generic, more likely to be taken).

### App product name: ArthaSuite

**Chosen: `ArthaSuite`** (12 December 2026), for the commercial app. The app repository is `arthasuite` (and, later, `arthasuite-api` and `arthasuite-web`); the product is marketed as ArthaSuite, built on the open-source `arthacalc` core. The product name is what clients see (the app title, logo and marketing text); it is cheap to change late because no code depends on it. The app's rule "no branding beyond the package logo" (`maintain-app`) must be updated once a product name exists.

Candidates that were considered, all in the Artha family: **Arthadesk** (a desk for advisors and CAs), **Arthaplan**, **Arthalens**, **Arthasetu**, **Arthamitra**. A separate brand (for example a word like *Nidhi* or *Lakshya*) is the alternative; avoid names that resemble government schemes (*Mudra*, *Bharat*).

**Arthadesk: checked 12 December 2026, not clear. Do not use it as it stands.**

- **An Indian product already uses this name:** `arthadesk.in` serves "Artha-Desk, GST Billing & POS Software for Indian Shops". That is the same market (GST and billing for Indian businesses), so a trademark or confusion problem is likely.
- GitHub: an account `ArthaDesk` already exists (created April 2026, one public repository), so `github.com/arthadesk` is taken.
- `arthadesk.com` returns HTTP 410 and has a DNS record (held or parked); `arthadesk.in` is in use as above. `.org`, `.app` and `.io` had no DNS record, which does not prove they are free.
- CRAN, PyPI and npm: free (a 404 on each registry page).
- Web search: no other product by this name. Similar names exist in Indian finance software (Arthastra, Arth, Artha Fintech, ArthaYantra), which shows the *Artha-* space is crowded and makes the trademark search more important.

**Artha360, ArthaOne and ArthaSuite: checked 12 December 2026**

| Name | GitHub, CRAN, PyPI, npm | Domains | Web search | Verdict |
|---|---|---|---|---|
| **Artha360** | All free | `artha360.com` is a **live product**: "Artha", eCommerce advertising automation (it names itself `www.artha360.com`). `artha360.in` is parked. `.org`, `.app`, `.io` have no DNS record | That product only | **Do not use.** The name is in use for software |
| **ArthaOne** | All free | `arthaone.com` redirects to a domain-sale lander (parked, for sale). `arthaone.app` is held ("Coming Soon"). `arthaone.in` resolves. `.org` and `.io` have no DNS record | No product by this name | **Possible, with a domain cost.** The `.com` may be bought; the `.app` and `.in` are held by others |
| **ArthaSuite** | All free | `arthasuite.com` is held (a stopped Scalingo app). `.in`, `.org`, `.app`, `.io` have no DNS record | No product by this name | **Cleanest of the three** on availability |

- "Suite", "One" and "360" are descriptive suffixes. Trademark offices give descriptive words little protection, so these names are weaker marks than a distinctive word, even when nothing conflicts today. Ask the trademark searcher about this.
- The *Artha-* space in Indian finance software is crowded: ArthYaan (cloud wealth platform aimed at family offices, chartered accountants and financial advisors, which is the same customer group), Arthastra, Arth, Artha Fintech, ArthaYantra. Names close to these invite confusion, whatever the registries say.
- Web search shows only what is indexed. It does not replace the IP India trademark register.

**Still to do**

- [ ] Check `arthasuite.com` (held; find out whether it is for sale) and register the domain you will use, for example `arthasuite.in`, `.app` or `.io`, which had no DNS record on 12 December 2026.
- [ ] Reserve the GitHub account or organisation `arthasuite` (free on 12 December 2026) **before stage 3**. The app repositories go there, and the core stays under `arthacalc`.
- [ ] Search the IP India trademark register (finance and software classes) for *ArthaSuite* and *Artha*, and ask the searcher about the descriptive word "Suite". Do this before any client sees the name.
- [ ] Update the `maintain-app` skill and the app plan for the branding rule ("no branding beyond the package logo"), and decide where the name appears (title, logo, Guide). Do this in the app repository, after stage 3.
- [ ] Keep the name out of the core: the `arthacalc` package, its docs and its site do not mention ArthaSuite, so the open-source core stays neutral.

## 5. ⚖️ Licence

Not legal advice; get a lawyer's view before selling anything. Decide before CRAN and before accepting outside contributions.

- Today the core is `GPL (>= 2)`. CRAN accepts it, and it also accepts permissive licences.
- **GPL and a hosted service:** running the app yourself and charging for access does not distribute the code, so the GPL is not triggered. The GPL also protects the core from closed-source forks.
- **GPL and installable copies:** an app that loads a GPL package in the same R process is generally treated as a combined work, so distributing it would require the app to be GPL too. Shiny is itself GPL-3, which adds to this. Check the licence of every app dependency.
- **Options:**
  1. Host everything (SaaS or a managed deployment per client). Simplest. Keeps GPL.
  2. Relicense the core to a permissive licence (for example MIT). Anyone, including competitors, can then build on it.
  3. Have the commercial app talk to the core only through an HTTP API (arm's length).
- The maintainer is the sole copyright holder today, so every option is still open. Accepting outside contributions without a contributor agreement narrows this later.
- Record the decision in `DESCRIPTION`, `LICENSE` and the app repository's licence file. Ask before editing `LICENSE` (see `CLAUDE.md`).

## 6. 💰 Business model

Not decided. Design for **open core plus a hosted app**.

- **Free and open:** the calculation core with sourced rules. Open rules build trust for tax numbers, and CRAN gives credibility and discoverability.
- **Paid:** the hosted app and what surrounds it:
  - multi-user accounts,
  - bulk runs, saved portfolios and jobs, reports,
  - support,
  - promptly updated rules after each Budget,
  - white-label or a deployment per client.
- **Pricing candidates:** per client (annual), per seat (subscription), or API usage. Decide in stage 7 with real feedback.
- **Start small:** a few pilot clients on a hosted deployment, billed by hand. Build accounts, billing and multi-tenancy only after someone pays.
- Every screen keeps the disclaimer that the output is not tax advice.

## 7. 🧰 Technology

**Frontend options**

| Need | Shiny | API plus JS frontend (Next.js or SvelteKit) | webR or shinylive |
|---|---|---|---|
| Build speed (app exists) | best | slower, UI rewritten | moderate |
| Many concurrent public users | weak: needs ShinyProxy, Posit Connect or Kubernetes | strong: stateless API, scale horizontally | strongest: the browser does the work |
| Mobile, SEO, shareable pages | mediocre | strong | mediocre |
| Hosting cost | a server per N users | cheap | static hosting, almost free |
| Privacy (income stays on the device) | data goes to the server | data goes to the server | data stays on the device |

- **Now:** keep Shiny. Good for internal use, demos and the bulk and job features.
- **API:** add a thin `plumber` service over the core only when a client needs integration. The calculators are pure functions on data frames and take milliseconds, so scaling is more containers behind a load balancer.
- **Public product:** if it goes public, build a lightweight JS frontend on the API.
- **Experiment:** try webR or shinylive. It suits a privacy-sensitive tax tool and the offline rule. First check that `plyr` and the other dependencies exist for WebAssembly.
- The `callr` background jobs do not carry over to a public multi-user setting; that needs a proper queue.

### When to switch away from Shiny

Shiny stays through the demo and the hosted pilots. Moving to an API plus a JS frontend is a decision for when a trigger below is met, not before. Each trigger names the step it leads to.

| Trigger | What it means | Step |
|---|---|---|
| A client needs the calculations inside their own system | Integration, not a screen | Build `arthasuite-api` (`plumber`) over the core; the app can stay Shiny |
| Public self-service sign-up is planned | Many anonymous users, own accounts | Build the public frontend on the API |
| Mobile use, search visibility (SEO) or embedding in other sites matters | Shiny is weak at all three | Build the public frontend on the API |
| Concurrent users make hosting cost or response time a real problem | More than a few dozen sessions at once on the pilot server | First try ShinyProxy, Posit Connect or containers; if cost is still too high, the public frontend |
| Per-user subscription with self-service billing is chosen (section 6) | Accounts, plans, billing, limits | Public frontend and API, with a proper job queue replacing `callr` |
| Clients need installable copies and the Shiny GPL-3 licence blocks it (section 5) | Licence, not performance | Host it, or an API-based frontend |
| Income data must not leave the user's device | Privacy selling point | Try webR or shinylive |

- None of these is met today. Review the table at the start of stage 7 and again after each pilot.
- Before switching, the registry, the shared fixtures and the exported contract (section 8) must be in place. They are what makes the rewrite cover screens only.
- Switching is a new repository or a new app folder, not a change to the core.

### Keep the switch cheap (do this now, while the app is a demo)

The app is about 7,500 lines of R in `R/app*.R`. Everything in it is rewritten if the frontend changes, so the aim is to keep as much as possible **outside** it, or in a form a JS frontend can reuse. Apply these rules to every app change from now on:

1. **No logic in the app** (existing rule). Calculations, row checks, working, rates used and overview figures stay in the core.
2. **Forms come from the core registry** (section 8), not from `app_forms()` written by hand. The registry is the one description of inputs that both frontends read.
3. **Results are plain tables.** The contract returns data frames or lists that turn into JSON without loss. The app must not depend on the `ITR`/`GST` S3 classes, Shiny reactive objects or anything R-specific.
4. **Chart data is prepared outside the chart code.** The overview figures come from core functions; the app only styles them. The charts are `echarts4r` pipelines today. ECharts is also a JavaScript library, so the styling decisions (colours, labels, tooltip formats) can be carried over, but the R pipelines themselves are rewritten. Keep chart code short and free of calculation.
5. **Text lives in markdown** (`inst/app/content/`, the Guide, the manual). A JS frontend can render it unchanged. Keep every input's `### <label>` entry there, as now.
6. **Storage and jobs behind plain interfaces.** Projects are files on disk (`R/app_projects.R`) and background runs use `callr` (`R/app_mod_jobs.R`). Keep each behind a few functions (save, load, list, delete; submit, status, result) so a database and a job queue can replace them without touching the screens.
7. **No new Shiny-only features without a note here.** If a feature only works because of Shiny's reactivity, record it in the "rewritten" column below so the cost of switching is known.
8. **Contract tests, not screen tests, are the safety net.** The shared fixtures run against the core, and later against the API, so a new frontend is checked by the same numbers.

### What is reused and what is rewritten

| Reused as it is | Rewritten |
|---|---|
| The core: calculators, rule data, registry, tests | `R/app*.R`: wizard, bulk, pager, overview, jobs, portfolio and dashboard modules |
| Shared fixtures and the contract tests | Charts (the `echarts4r` pipelines; styling choices carry over) |
| Markdown content, Guide, user manual | Theme and layout (`bslib`, `www/`) |
| Sample data scripts (`make_sample_data.R`), CSV templates | Reports (`R/app_report.R`) unless a server-side renderer is kept |
| Business decisions, pricing, rules updates | Projects and jobs storage (replaced by a database and a queue) |

### Steps to take when a trigger is met

Do these in order. Stop after any step if the trigger is already answered (for example, a client who only needs integration stops after step 3).

1. **Record the decision.** Write the trigger and the date in this file. Pick the target: API only, API plus public frontend, or webR.
2. **Freeze the Shiny app.** Tag it in the app repository. It keeps serving the pilots while the new parts are built; no new features go into it.
3. **Build the API** (`arthasuite-api`, `plumber`, a container):
   - JSON in, JSON out, versioned (`/v1/`).
   - Endpoints generated from the registry: list calculators and their inputs, calculate (single and batch), check rows, working and rates used, rates and supported years.
   - API key authentication and rate limits; an OpenAPI description.
   - The shared fixtures run against the running API as contract tests.
4. **Choose the frontend** (new repository `arthasuite-web`, private). Decide the stack then; Next.js and SvelteKit are the candidates. Generate forms from the registry; reuse the markdown content and the chart styling choices.
5. **Port screens in order of value.** Start with one calculator end to end (for example SIP), prove the loop, then the income tax wizard, GST, bulk, overview. Each ported screen is checked on the fixtures.
6. **Replace the server parts:** accounts and sign-in, a database for portfolios and projects, a job queue for bulk runs (replacing `callr`), report generation (PDF or HTML), billing if the model needs it.
7. **Run both side by side.** Compare the two frontends on the fixtures and on `make_sample_data.R` bulk runs. Move pilot clients one at a time.
8. **Retire Shiny** from client use. Keep it as an internal tool or archive the repository.
9. **Update the docs:** this plan, both `CLAUDE.md` files, the Guide, and `shiny-app.md` (or its replacement).

## 8. 🔌 The contract between core and app

Today the app reaches into internal functions with `:::`. The split needs a stable public contract.

- **Calculation-related functions the app uses** (`check_*_rows()`, working, rates used, overview figures, insights, `tax_rules()`, `supported_years()`) stay in the core. Export the ones the app needs and document them. This relaxes the "only calculators are public" rule in `CLAUDE.md`; update the rule in stage 4.
- **Calculator registry in the core:** a machine-readable description of each calculator (inputs, types, limits, labels, output columns). The app, an API and any other frontend build their forms from it. Today `app_registry()` and `app_forms()` hold this on the app side.
- **Stays in the app:** screens, charts, step text, reports, projects, jobs, guide, manual, styling.
- **Versioning:** semantic versions for the core. `NEWS.md` states rule-data changes. The app declares a minimum core version.
- **Shared fixtures:** keep the hand-computed cases as language-neutral CSV or JSON. The core tests and the app contract tests both use them.

## 9. 🔁 Avoiding double work

1. The core is the single source of truth; the app has no logic (already a rule).
2. One registry in the core; a new calculator is one change, and the app picks it up.
3. Shared fixtures for tests in both repositories.
4. The app uses released core versions only; never develop both against a moving `main`.
5. Freeze the app's scope until the core is on CRAN. It is a demo.
6. No API until a client asks.
7. Rules are updated in one place (`data-raw/` in the core), with the `add-financial-year` and `update-rule-data` skills.
8. Each repository gets its own `CLAUDE.md` and `AGENTS.md`; rules move with their code.

## 10. 🛣️ Roadmap and refactoring stages

Ask for one stage at a time. Each stage ends with its checks passing and a commit made with the `commit-changes` skill.

### Stage 0: decisions

- [ ] Finish the name checks (section 4): domain, trademark, GitHub organisation. The name `arthacalc` is chosen.
- [ ] Choose the licence and how clients receive the app (section 5).
- [ ] Ask a lawyer about the licence if installable copies are planned.

### Stage 1: freeze and back up

- [ ] Commit this plan and any uncommitted work.
- [ ] Make an offline backup of the whole repository (`git clone --mirror` to a private location **outside** this folder and outside any synced public folder). The history is about to be rewritten, so this mirror is the only copy of the old history once the force-push is done.
- [ ] Tag the last combined state in the **mirror only** (for example `combined-final`). **Never push this tag**; it would publish the app history.
- [x] Check the GitHub repository for open pull requests, forks, releases and tags (`gh pr list`, `gh release list`, `gh api repos/Poduval/arthacalc/forks`). Checked 12 December 2026: **no open pull requests, no releases, no forks**. Tags were not checked; repeat the check just before stage 4. This keeps stage 8 small.
- [ ] Do **not** rewrite, rename or force-push yet.

### Stage 2: inventory the coupling

- [ ] List every function in `R/` that the app calls, including `:::` calls and functions in calculator files that exist only for the app.
- [ ] Classify each as core (calculation-related), app (presentation) or unclear.
- [ ] List the app-only paths: `R/app*.R`, `inst/app/`, app skills (`maintain-app`, `test-app`), app scripts under `dev/scripts`, `dev/todos/shiny-app.md`, `dev/user_manual_*.pdf`, the logo if app-only. This list is used twice: kept in stage 3, removed in stage 4.
- [ ] Record the result in this file as a table.

### Stage 3: create the private app repository with history

- [ ] Work in a **fresh clone** of the mirror, never in the working folder.
- [ ] Extract the app paths with `git filter-repo --path ...` so their history is kept.
- [ ] Create `arthasuite` as a **private** repository and push the extract there.
- [ ] Set it up as an R package that imports the core, with the core pinned (`Remotes:` with a tag, or `renv`). It cannot be fully tested until stage 5 gives the core its new name; use the pre-split core from the mirror meanwhile.
- [ ] Add the app's own `CLAUDE.md` and `AGENTS.md`.

### Stage 4: rewrite the core's history (drop the app)

Ask before running; this is the destructive stage.

- [ ] Work in another **fresh clone** of the mirror.
- [ ] Run `git filter-repo --invert-paths` with the stage 2 list, so every commit loses the app paths.
- [ ] Check the result: `git log --all -- R/app_mod_wizard.R inst/app dev/user_manual_v26.12.pdf` shows nothing; search the history for app strings; check the size of `.git`.
- [ ] Decide what to do with the `gh-pages` branch (the old pkgdown site): rewrite it too, or delete it and rebuild the site in stage 6 as an orphan branch. Release and tag objects must also be clean.
- [ ] Do **not** push yet.

### Stage 5: rename and clean the core

- [x] Fix the links that still use the old name: `URL:` in `DESCRIPTION`, the docs badge and reference link in `README.md`, `url:` in `_pkgdown.yml`. They point at the old Pages address, which is now a 404 (the repository rename is already done).
- [x] In the rewritten clone, rename the package everywhere (section 4): `DESCRIPTION`, `NAMESPACE`, roxygen, README, `_pkgdown.yml`, tests, agent guides, URLs. Follow `sync-function-changes`.
- [x] Remove `app()` and what remains of the app: `R/app*.R` and `inst/app/` are already gone from history, so remove the references (`app()` export, `app_registry()` callers, docs, README).
- [x] Remove the app `Suggests` (shiny, bslib, echarts4r, htmlwidgets, and `callr` if only the app used it).
- [x] Add the calculator registry; export the public contract (section 8).
- [x] Update `CLAUDE.md`, `AGENTS.md`, README, `_pkgdown.yml`, the package doc and `NEWS.md`; follow `manage-exports-and-site`.
- [x] Add the shared fixtures.
- [x] Run `air format .`, then `sh dev/scripts/check_all.sh`.
- [x] Point the app repository at this core and get the app running. Done 13 December 2026 against the local core (`R CMD INSTALL`): 558 app tests pass, `R CMD check` is clean, and the app answers (`smoke_app.R`).
- [ ] Push the core, tag a version (ask first), and pin the app to the tag in `Remotes:`. The app's CI fails until the core with the registry is on GitHub.

**Stage 5 record (13 December 2026).** Contract: 33 functions were exported from the core (row checks, templates, rates used, working, overview and planning functions, `supported_years()`, `rule_version()`, `hra_cities()`), plus `calculator_registry()` in `R/registry.R` (plain data: inputs, labels, defaults, output columns, 12 calculators) and `inst/fixtures/contract_cases.csv` (15 hand-computed cases run by `test-contract.R` in the core and `test-app-contract.R` in the app). The app imports `arthacalc`, has a generated `NAMESPACE`, and no `:::`. Left in the app, by design: the wizard steps, the charts, the bulk and overview settings and the show/hide of inputs.

### Stage 6: publish the core

Ask before each step; the force-push and the rename are hard to undo.

- [ ] Re-check that no app code, app docs or user manual are in the repository, its history or the tarball.
- [x] Rename the GitHub repository to `arthacalc`. **Done early on 12 December 2026** (by the maintainer, in GitHub). The repository is still public and still holds the app in its history; the rename changed nothing about that. GitHub redirects the old URL; the old pkgdown address (`poduval.github.io/EasyCalculator/`) now returns 404 and the site answers at `poduval.github.io/arthacalc/`.
- [x] (done 12 December 2026: `main` force-pushed, `gh-pages` deleted and rebuilt, Pages re-enabled) Force-push the rewritten branches and tags (`--force-with-lease`). Delete any old `combined-final` or release that points at old history.
- [x] Rebuild the pkgdown site at the new URL. Leave a notice at the old Pages address if it can be kept, or accept that it breaks.
- [x] Update the local `origin` remote (done 12 December 2026: `https://github.com/Poduval/arthacalc.git`).
- [ ] Rename the local folder.
- [ ] Run the `r-cran-extrachecks` skill; check URLs, examples, size and the licence files.
- [x] Set up a basic CI (R CMD check).
- [ ] Submit to CRAN. Ask before bumping the version, tagging or publishing (see `CLAUDE.md`).
- [ ] After acceptance, switch the app's dependency to the CRAN version.

### Stage 7: grow the app and the business

- [ ] Resume app features (the app plan in `shiny-app.md`, moved to the app repository and updated for the split).
- [ ] Run pilot clients on a hosted deployment; collect feedback.
- [ ] Decide the pricing model (section 6).
- [ ] Build accounts, billing and multi-tenancy only when someone pays.

### Stage 8: aftercare of the old name

- [ ] Ask GitHub support to purge cached objects and pull request refs for the old history, if the stage 1 check found pull requests or forks, or if you want the old app history unreachable by SHA.
- [ ] Update every place that links to the old name or site: LinkedIn posts and profile, any shared links. The GitHub URL redirects; the Pages URL does not.
- [ ] Keep the offline mirror in a private place for as long as you might need the old history.

### Stage 9: optional

- [ ] `arthasuite-api` with `plumber`, when a client needs integration.
- [ ] webR or shinylive experiment.
- [ ] A public JS frontend on the API.
- [ ] More calculators in the core, following the `add-calculator` skill.

## 11. 🐍 R or Python for the core

Stay with R.

- The engine is vectorised table logic (join slabs, apply caps, compute), which suits R. It is already built, tested and hand-verified.
- Calculations take milliseconds, so language speed is not the bottleneck. Scaling means more instances; `plumber` in a container is enough.
- The real asset is the rule data in CSV with sources and effective dates. It is language-neutral. With shared fixtures, a later port is mostly mechanical.
- **Costs of R:** fewer contributors and hosts, a larger memory footprint per process, and less common production tooling than Python (FastAPI) or TypeScript.
- **Revisit** only for heavy public traffic or a team that works in Python or TypeScript. Even then, port behind the same fixtures; do not rewrite from scratch.

## 12. ⚠️ Risks

| Risk | Mitigation |
|---|---|
| **App source is already public** in this repository and its history (published before the split) | A rewrite plus force-push removes it from the repository, but not from existing clones, forks, cached SHAs or pull request refs. Accept that, or ask GitHub support to purge (stage 8). Decide after the stage 1 check |
| Force-push rewrites public history and cannot be undone | Offline mirror backup in stage 1; ask before stage 4 and stage 6; use `--force-with-lease` |
| The `combined-final` tag or an old release is pushed and republishes the app | Tag only in the mirror; delete old tags and releases pointing at old history in stage 6 |
| App code remains in the core (history, `gh-pages`, tarball) | Stage 4 checks, then re-check in stage 6 before pushing |
| Old pkgdown site and links break | GitHub redirects the repository URL but not Pages; rebuild the site and update links (stages 6 and 8) |
| Licence blocks selling installable copies | Decide in stage 0; host the app, or relicense, or use an API |
| App breaks when the core changes | Pinned versions, contract tests, shared fixtures |
| Contract is too small, and the app keeps using `:::` | Stage 2 inventory; the app repository's checks fail on `:::` |
| The rename breaks docs and links | Name `arthacalc` chosen; checks finished in stage 0; follow `sync-function-changes` in stage 5 |
| CRAN rejects the package | `r-cran-extrachecks` skill; keep dependencies light |
| Building billing and accounts too early | Hand-billed pilots first (stage 7) |
| Tax output treated as advice | Disclaimer on every screen; sourced rules |
| Two repositories drift apart | Each has its own `CLAUDE.md`; the core's `NEWS.md` states rule changes |
