# Traceability Matrix

Exemplary mapping between the requirements defined in [SPEC.md](SPEC.md)
(single source of truth) and the artifacts that implement or verify them.

Status legend:

- ✅ **covered** — implementation artifact references the requirement ID
- 🔎 **verified** — no direct code change, but verified by a CI job or check
- 🤝 **process** — a process/analysis requirement; satisfied by workflow, not by code
- ⚠️ **gap** — implemented, but no requirement ID annotation in the artifact yet

This file is a **snapshot** and must be updated whenever `SPEC.md` or the
referenced artifacts change. A future CI check (see "Maintenance" below) can
derive the ID references automatically.

Artifact links use GitHub-style line anchors (`file#L<n>`) pointing to the
relevant implementation. Line numbers may shift as code evolves.

## Structure (RS)

| ID | Requirement (summary) | Artifact(s) | Status | Notes |
|------|----------------------|-------------|--------|-------|
| RS-0 | Consider wir-gruenden-in-deutschland.de structure | — | 🤝 process | Analysis performed during template design; documented in [README.md](README.md) |
| RS-1 | Consider ihk.de structure | — | 🤝 process | Analysis performed during template design; documented in [README.md](README.md) |
| RS-2 | Merge structures, notify + confirm with user | — | 🤝 process | Agent workflow rule; no code artifact |
| RS-3 | Consider fachkundige Stellungnahme / § 93 SGB III structure (freelancer/solo plans) | — | 🤝 process | Analysis requirement; applied when designing freelancer-oriented sections |
| RS-4 | Consider KfW ERP-Gründerkredit StartGeld structure (company plans) | — | 🤝 process | Analysis requirement |
| RS-5 | Consider KfW ERP-Förderkredit Gründung und Nachfolge structure (company plans) | — | 🤝 process | Analysis requirement |
| RS-6 | Consider KfW ERP-Förderkredit KMU structure (company plans) | — | 🤝 process | Analysis requirement |
| RS-7 | Consider KfW Förderkredit großer Mittelstand structure (company plans) | — | 🤝 process | Analysis requirement |
| RS-8 | Consider BMWE existenzgruendungsportal.de businessplan checklist structure (company plans) | — | 🤝 process | Analysis requirement |
| RS-9 | Consider gruenderplattform.de businessplan guide structure (all plans) | — | 🤝 process | Analysis requirement |

## Data model (RD)

| ID | Requirement (summary) | Artifact(s) | Status | Notes |
|------|----------------------|-------------|--------|-------|
| RD-0 | JSON schema in `template/business-plan-0.1.0.schema.json` | [template/business-plan-0.1.0.schema.json](template/business-plan-0.1.0.schema.json) | ✅ covered | File exists; `$schema` = draft 2020-12; [schema description](template/business-plan-0.1.0.schema.json#L5) references RD-0 to RD-4 |
| RD-1 | Schema consistent with document structure | [template/business-plan-0.1.0.schema.json#L5](template/business-plan-0.1.0.schema.json#L5) | ✅ covered | Top-level properties map to canonical sections; schema description references RD-1 |
| RD-2 | JSON Schema 2020-12 compliance | [template/business-plan-0.1.0.schema.json#L2](template/business-plan-0.1.0.schema.json#L2) | ✅ covered | `"$schema": "…/draft/2020-12/schema"` |
| RD-3 | IDSA Rulebook compliance | [template/business-plan-0.1.0.schema.json#L5](template/business-plan-0.1.0.schema.json#L5) | ⚠️ gap | Annotated in schema description; actual compliance evidence pending manual review |
| RD-4 | IDS Certification compliance | [template/business-plan-0.1.0.schema.json#L5](template/business-plan-0.1.0.schema.json#L5) | ⚠️ gap | Annotated in schema description; actual compliance evidence pending manual review |
| RD-5 | `meta.locale` BCP-47 enumeration, European regions | [lib.typ#L7](lib.typ#L7), [template/business-plan-0.1.0.schema.json#L38](template/business-plan-0.1.0.schema.json#L38) | ✅ covered | "SPEC.md RD-5 to RD-7"; locale `enum` in schema |
| RD-6 | `en-US` considered for translation | [lib.typ#L149](lib.typ#L149), [template/business-plan-0.1.0.schema.json#L40](template/business-plan-0.1.0.schema.json#L40) | ✅ covered | `en-US` present in schema enum; fall-back logic in `_translation` |
| RD-7 | Locale enumeration defined in schema, user-confirmed changes | [lib.typ#L7](lib.typ#L7), [template/business-plan-0.1.0.schema.json#L38](template/business-plan-0.1.0.schema.json#L38) | ✅ covered | `lib.typ:7` references RD-7 |
| RD-8 | Plan types with per-type required property sets | [template/business-plan-0.2.0.schema.json#L5](template/business-plan-0.2.0.schema.json#L5), [template/business-plan-0.2.0.schema.json#L125](template/business-plan-0.2.0.schema.json#L125) | ✅ covered | `meta.plan-type` enum + `allOf`/`if`/`then` conditional requirements in schema 0.2.0; description references RD-8 |

## Content (RC)

| ID | Requirement (summary) | Artifact(s) | Status | Notes |
|------|----------------------|-------------|--------|-------|
| RC-0 | JSON-based data loading | [lib.typ#L3](lib.typ#L3), [template/main_en.typ#L8](template/main_en.typ#L8), [template/main_de.typ#L8](template/main_de.typ#L8) | ✅ covered | `json()` loading annotated with RC-0, RC-1, RC-2 |
| RC-1 | Loading uses schema of RD-0 | [template/business-plan-0.1.0.schema.json](template/business-plan-0.1.0.schema.json) | ✅ covered | Schema is referenced by CI validation |
| RC-2 | Supports JSON Schema 2020-12 (RD-2) | [template/business-plan-0.1.0.schema.json#L2](template/business-plan-0.1.0.schema.json#L2) | ✅ covered | Same as RD-2 |
| RC-3 | `data_company_en.json` schema-compliant | [.github/workflows/ci.yml#L49](.github/workflows/ci.yml#L49), [template/data_company_en.json](template/data_company_en.json) | ✅ covered | "Validate english example data (RC-3)" job step |
| RC-4 | `data_company_de.json` schema-compliant | [.github/workflows/ci.yml#L54](.github/workflows/ci.yml#L54), [template/data_company_de.json](template/data_company_de.json) | ✅ covered | "Validate german example data (RC-4)" job step |
| RC-5 | `data_freelancer_full-time.json` schema-compliant | [.github/workflows/ci.yml#L59](.github/workflows/ci.yml#L59), [template/data_freelancer_full-time.json](template/data_freelancer_full-time.json) | ✅ covered | "Validate full-time freelancer example data (RC-5)" job step |
| RC-6 | `data_freelancer_part-time.json` schema-compliant | [.github/workflows/ci.yml#L64](.github/workflows/ci.yml#L64), [template/data_freelancer_part-time.json](template/data_freelancer_part-time.json) | ✅ covered | "Validate part-time freelancer example data (RC-6)" job step |

## Layout (RL)

| ID | Requirement (summary) | Artifact(s) | Status | Notes |
|------|----------------------|-------------|--------|-------|
| RL-0 | Consider typst/templates layouts | — | 🤝 process | Analysis during design |
| RL-1 | Consider typst universe layouts | — | 🤝 process | Analysis during design |
| RL-2 | Merge layouts, notify + confirm with user | — | 🤝 process | Agent workflow rule |

## Features (RF)

| ID | Requirement (summary) | Artifact(s) | Status | Notes |
|------|----------------------|-------------|--------|-------|
| RF-0 | Use typst/packages as reference | — | 🤝 process | Research reference |
| RF-1 | PDF export support | [.github/workflows/ci.yml#L86](.github/workflows/ci.yml#L86) | ✅ covered | `typst compile` steps (PDF 2.0 and PDF/A+UA) |
| RF-2 | PDF version 2.0 | [.github/workflows/ci.yml#L86](.github/workflows/ci.yml#L86), [.github/workflows/ci.yml#L105](.github/workflows/ci.yml#L105) | ✅ covered | "Compile (PDF 2.0)" + `%PDF-2.0` header check |
| RF-3 | PDF/UA support | [.github/workflows/ci.yml#L96](.github/workflows/ci.yml#L96) | ✅ covered | "Compile (PDF/A-3b + PDF/UA-1)" step |
| RF-4 | PDF/A support | [.github/workflows/ci.yml#L96](.github/workflows/ci.yml#L96) | ✅ covered | "Compile (PDF/A-3b + PDF/UA-1)" step |
| RF-5 | Comply with typst/packages packaging conventions (typst.toml manifest) | [typst.toml#L1](typst.toml#L1) | ✅ covered | `typst.toml` manifest annotated (RF-5); required fields `name`, `version`, `entrypoint`, `authors`, `license`, `description`, `compiler` present |

## Internationalization (RI)

| ID | Requirement (summary) | Artifact(s) | Status | Notes |
|------|----------------------|-------------|--------|-------|
| RI-0 | i18n of all built-in strings via `meta.locale` | [lib.typ#L7](lib.typ#L7), [lib.typ#L21](lib.typ#L21) | ✅ covered | "RI-0 to RI-3"; German translation table |
| RI-1 | Titles resolved from per-locale dictionary, not hardcoded | [lib.typ#L722](lib.typ#L722), [lib.typ#L149](lib.typ#L149) | ✅ covered | `_translation(locale)` resolver |
| RI-2 | Locale drives `text.lang`/`text.region`, number/currency/date formatting | [lib.typ#L859](lib.typ#L859), [lib.typ#L213](lib.typ#L213), [lib.typ#L207](lib.typ#L207), [lib.typ#L161](lib.typ#L161) | ✅ covered | `format-number`, `currency-symbol`, `_num-separators` |
| RI-3 | `de-DE` default, backward compatible | [lib.typ#L213](lib.typ#L213), [lib.typ#L149](lib.typ#L149) | ✅ covered | Default argument `locale: "de-DE"`; fall-back in `_translation` |

## Example (RE)

| ID | Requirement (summary) | Artifact(s) | Status | Notes |
|------|----------------------|-------------|--------|-------|
| RE-0 | English example data file | [template/data_company_en.json](template/data_company_en.json) | 🔎 verified | Validated as RC-3 in CI (data files cannot carry annotations: top-level `additionalProperties: false`) |
| RE-1 | German example data file | [template/data_company_de.json](template/data_company_de.json) | 🔎 verified | Validated as RC-4 in CI (same as RE-0) |
| RE-2 | English PDF export | [template/company_en.pdf](template/company_en.pdf) | 🔎 verified | Generated and validated in CI [build job](.github/workflows/ci.yml#L86) |
| RE-3 | German PDF export | [template/company_de.pdf](template/company_de.pdf) | 🔎 verified | Generated and validated in CI [build job](.github/workflows/ci.yml#L86) |
| RE-4 | Full-time freelancer example data file (RS-3) | [template/data_freelancer_full-time.json](template/data_freelancer_full-time.json) | 🔎 verified | Validated as RC-5 in CI (data files cannot carry annotations: top-level `additionalProperties: false`) |
| RE-5 | Full-time freelancer PDF export | [template/freelancer_full-time.pdf](template/freelancer_full-time.pdf) | 🔎 verified | Generated and validated in CI [build job](.github/workflows/ci.yml#L86) |
| RE-6 | Part-time (nebenberuflich) freelancer example data file | [template/data_freelancer_part-time.json](template/data_freelancer_part-time.json) | 🔎 verified | Validated as RC-6 in CI (data files cannot carry annotations: top-level `additionalProperties: false`) |
| RE-7 | Part-time freelancer PDF export | [template/freelancer_part-time.pdf](template/freelancer_part-time.pdf) | 🔎 verified | Generated and validated in CI [build job](.github/workflows/ci.yml#L86) |

## Tooling (RT)

| ID | Requirement (summary) | Artifact(s) | Status | Notes |
|------|----------------------|-------------|--------|-------|
| RT-0 | Typst version 0.15.1 | [typst.toml#L5](typst.toml#L5), [.github/workflows/ci.yml#L81](.github/workflows/ci.yml#L81) | ✅ covered | `compiler = "0.15.1"` annotated (RT-0); pinned `typst-version` in CI (RT-0) |
| RT-1 | pdf-writer used for PDF generation | [.github/workflows/ci.yml#L84](.github/workflows/ci.yml#L84) | ✅ covered | Comment in "Compile (PDF 2.0)" step |
| RT-2 | typstyle for formatting | [.github/workflows/ci.yml#L14](.github/workflows/ci.yml#L14) | ✅ covered | `typstyle-action@v1.0.1` annotated (RT-2, RCI-3) |
| RT-3 | jsonschema-cli for data validation | [.github/workflows/ci.yml#L38](.github/workflows/ci.yml#L38) | ✅ covered | Install step annotated (RT-3, RT-7) |
| RT-4 | Spec consistency validated using an LLM | — | 🤝 process | Manual agent step |
| RT-5 | pdftotext data-mapping verification | [.github/workflows/ci.yml#L162](.github/workflows/ci.yml#L162), [prek.toml#L14](prek.toml#L14) | ✅ covered | `validate-pdf` job; `.agents/skills/typst-template-spec-pdf-export-validation/`; local prek hook `validate-pdf-exports` (pre-commit guard) |
| RT-6 | Traceability matrix `TRACEABILITY.md`; annotations or classification per requirement; dangling IDs are errors; agent skill for automation | [TRACEABILITY.md](TRACEABILITY.md), [.agents/skills/typst-template-spec-traceability/SKILL.md](.agents/skills/typst-template-spec-traceability/SKILL.md), [scripts/traceability_check.py](.agents/skills/typst-template-spec-traceability/scripts/traceability_check.py) | ✅ covered | Implemented by the `typst-template-spec-traceability` skill and its checker script; this matrix is the RT-6 artifact |
| RT-7 | Rust-based CLI tools in CI installed from pinned prebuilt release binaries (no `cargo install` in CI) | [.github/workflows/ci.yml#L37](.github/workflows/ci.yml#L37) | ✅ covered | CI comment and install step annotated (RT-3, RT-7); pinned tag `cli-v0.65.0` |

## Continuous Integration (RCI)

| ID | Requirement (summary) | Artifact(s) | Status | Notes |
|------|----------------------|-------------|--------|-------|
| RCI-0 | One GitHub Action workflow exists | [.github/workflows/ci.yml#L1](.github/workflows/ci.yml#L1) | ✅ covered | Header comment annotated (RCI-0, RCI-1, RCI-2) |
| RCI-1 | Workflow stages from RL-0/RL-1 references; no change without confirmation | [.github/workflows/ci.yml#L1](.github/workflows/ci.yml#L1) | 🤝 process | Governance rule; artifact exists and is annotated (RCI-1) |
| RCI-2 | Merge workflows, notify + confirm | [.github/workflows/ci.yml#L2](.github/workflows/ci.yml#L2) | 🤝 process | Agent workflow rule; annotated in workflow header |
| RCI-3 | typstyle-action used | [.github/workflows/ci.yml#L14](.github/workflows/ci.yml#L14) | ✅ covered | Same step as RT-2; annotated (RCI-3) |
| RCI-4 | English PDF artifact on tagged commits | [.github/workflows/ci.yml#L130](.github/workflows/ci.yml#L130) | ✅ covered | "Upload english example PDF artifact (tagged)" |
| RCI-5 | German PDF artifact on tagged commits | [.github/workflows/ci.yml#L137](.github/workflows/ci.yml#L137) | ✅ covered | "Upload german example PDF artifact (tagged)" |
| RCI-6 | GitHub Release created for tagged commits after all stages succeeded | [.github/workflows/ci.yml#L198](.github/workflows/ci.yml#L198) | ✅ covered | "Create GitHub release with example PDFs" step in `release` job; annotated (RCI-6, RCI-7, RCI-9, RCI-11) |
| RCI-7 | Release assets: example PDFs incl. PDF/A-3b + PDF/UA-1 variants | [.github/workflows/ci.yml#L198](.github/workflows/ci.yml#L198) | ✅ covered | Same release step attaches all eight example PDFs (RCI-6, RCI-7, RCI-9, RCI-11) |
| RCI-8 | Full-time freelancer PDF artifact on tagged commits | [.github/workflows/ci.yml#L144](.github/workflows/ci.yml#L144) | ✅ covered | "Upload full-time freelancer example PDF artifact (tagged)" |
| RCI-9 | Release assets also include the full-time freelancer example PDFs (PDF 2.0 + PDF/A-3b/UA-1 variant) | [.github/workflows/ci.yml#L198](.github/workflows/ci.yml#L198) | ✅ covered | Same release step attaches full-time freelancer PDFs; annotated (RCI-9) |
| RCI-10 | Part-time freelancer PDF artifact on tagged commits | [.github/workflows/ci.yml#L151](.github/workflows/ci.yml#L151) | ✅ covered | "Upload part-time freelancer example PDF artifact (tagged)" |
| RCI-11 | Release assets also include the part-time freelancer example PDFs (PDF 2.0 + PDF/A-3b/UA-1 variant) | [.github/workflows/ci.yml#L198](.github/workflows/ci.yml#L198) | ✅ covered | Same release step attaches part-time freelancer PDFs; annotated (RCI-11) |

## Summary

| Section | Total | ✅ covered | 🔎 verified | 🤝 process | ⚠️ gap |
|---------|-------|-----------|------------|-----------|--------|
| Structure (RS) | 10 | 0 | 0 | 10 | 0 |
| Data model (RD) | 8 | 6 | 0 | 0 | 2 |
| Content (RC) | 7 | 7 | 0 | 0 | 0 |
| Layout (RL) | 3 | 0 | 0 | 3 | 0 |
| Features (RF) | 6 | 5 | 0 | 1 | 0 |
| Internationalization (RI) | 4 | 4 | 0 | 0 | 0 |
| Example (RE) | 8 | 0 | 8 | 0 | 0 |
| Tooling (RT) | 8 | 7 | 0 | 1 | 0 |
| CI (RCI) | 12 | 10 | 0 | 2 | 0 |
| **Total** | **66** | **39** | **8** | **17** | **2** |

The remaining ⚠️ gaps (RD-3, RD-4) are **not** documentation-only: they demand
actual compliance evidence (IDSA Rulebook / IDS Certification) that cannot be
provided by code annotations. They require a manual review pass.

All other requirements are annotated in their implementing artifacts, making
the matrix machine-checkable.

## Maintenance

Anchored in SPEC.md as RT-6. Recurring steps:

1. Run the checker: `python3 .agents/skills/typst-template-spec-traceability/scripts/traceability_check.py`.
2. Extract all requirement IDs from `SPEC.md` with `rg -o '\bR[A-Z]+-\d+\b'`.
3. Extract referenced IDs from `lib.typ`, `template/`, `.github/workflows/`
   the same way.
4. Fail on dangling references (ID in code, missing in `SPEC.md`) and
   report uncovered `MUST` requirements that are not marked 🤝 process or
   🔎 verified.
5. Regenerate or hand-update this matrix as part of the release process
   (see skill `.agents/skills/typst-template-spec-traceability/`).
