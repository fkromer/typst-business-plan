# typst-business-plan

A [Typst](https://typst.app) template for German business plans.
All content is loaded from a single JSON file.

This repository is optimized for **spec-driven agentic development**: all
structure, content, layout, features, tooling, and CI requirements are defined
in [SPEC.md](SPEC.md), the single source of truth for this project.

## Usage

Compile the example documents:

```sh
# PDF 2.0
typst compile --root . --pdf-standard 2.0 template/main_en.typ
typst compile --root . --pdf-standard 2.0 template/main_de.typ

# PDF/A-3b + PDF/UA-1 (accessible, archivable export)
typst compile --root . --pdf-standard a-3b,ua-1 template/main_en.typ
typst compile --root . --pdf-standard a-3b,ua-1 template/main_de.typ
```

> Note: PDF 2.0 is **not** compatible with PDF/A-3b / PDF/UA-1 (both require a
> PDF 1.4–1.7 base), so the two profiles are produced as separate exports.

### Editing content

Edit the example data file for your language
([`template/data_en.json`](template/data_en.json) or
[`template/data_de.json`](template/data_de.json)) to your needs.
Both files are validated against
[`template/business-plan-0.1.0.schema.json`](template/business-plan-0.1.0.schema.json).
Beyond opinionated structure and content... adjust as needed.

Financial tables (Kapitalbedarfsplan, Finanzierungsplan, Ertragsvorschau,
Liquiditätsplan, Standortmatrix, Break-even) are computed and typeset
automatically from the JSON data.

### Localization

Set `"locale"` in `meta` (e.g. `"en-GB"`, `"de-CH"`, `"en-US"`) to switch
section titles, built-in labels, number/currency formatting and Typst's
language settings. The supported locales (BCP-47 `language-REGION`, European
regions plus `en-US`) are defined as an enum in the JSON schema; the default
is `"de-DE"`. German and English are fully translated; other locales currently
fall back to German titles.

### Using the template function

```typst
#import "lib.typ": business-plan, plan-sections

#let data = json("data.json")
#business-plan(data, plan-sections(data))
```

(`data.json` is your own data file, e.g. a copy of `template/data_en.json`
adapted to your business.)

`plan-sections(data)` renders the canonical merged section order;
you should also be able to compose your own body from the exported section
helpers (`section`, `executive-summary`, `founders`, `financing`, `profitability`,
`planned-table`, `liquidity-plan`, `location-matrix`, `finance-table`,
`capital-requirements`, `break-even`, …).

## Tooling

- Formatting: [typstyle](https://github.com/typstyle-rs/typstyle) — run
  `typstyle -i lib.typ template`.
- PDF generation is performed by Typst, which uses
  [pdf-writer](https://github.com/typst/pdf-writer) internally; the CI
  additionally validates the produced PDF headers.
