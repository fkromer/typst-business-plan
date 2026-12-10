# Specification

This specification is the single source of truth for the development and
maintenance of this `typst` template and defines:

- structure,
- data model,
- content,
- layout,
- features.

In addition this specification defines features related:

- tooling and
- Continuous Integration (CI).

An example showcases the templates capabilities.

## Requirements

This specification uses
[RFC2119 key words](https://www.rfc-editor.org/info/rfc2119/)
`MUST`, `MUST NOT`, `SHOULD` and `SHOULD NOT` to define requirement priorities.
Non-requirements (`MUST NOT`, `SHOULD NOT`) may be included by intent to
prevent hallucinations. Depending on the used model capabilities this
usually helps in improving the quality of generated results.

### Structure

- RS-0: The document structure proposed by
  [wir-gruenden-in-deutschland.de](https://www.wir-gruenden-in-deutschland.de/en/planning-your-business/the-business-plan)
  MUST be considered.
- RS-1: The document structure proposed by
  [ihk.de](https://www.ihk.de/blueprint/servlet/resource/blob/1278838/8cf6919421bff5ddcf136c6b0e929bca/businessplan-checklisten-beschreibbar--data.pdf)
  MUST be considered.
- RS-2: The structure of proposals referenced in RS-0 to RS-9 MUST be analyzed.
  The structures MUST be merged, the user MUST be notified about potential
  structural conflicts and the user MUST be asked for confirmation
  before applying any structure related code changes.
- RS-3: The requirements of the fachkundige Stellungnahme according to
  [§ 93 SGB III](https://www.gesetze-im-internet.de/sgb_3/__93.html)
  (Gründungszuschuss, Agentur für Arbeit) MUST be considered for freelancer
  and solo self-employed business plans.
- RS-4: The document structure proposed by
  [KfW ERP-Gründerkredit – StartGeld > Formulare und Downloads](https://www.kfw.de/inlandsfoerderung/Unternehmen/Gr%C3%BCnden-Nachfolgen/F%C3%B6rderprodukte/ERP-Gr%C3%BCnderkredit-Startgeld-(067)/)
  MUST be considered for company business plans.
- RS-5: The document structure proposed by
  [KfW ERP-Förderkredit Gründung und Nachfolge](https://www.kfw.de/inlandsfoerderung/Unternehmen/Gr%C3%BCndung-und-Nachfolge/F%C3%B6rderprodukte/ERP-F%C3%B6rderkredit-Gr%C3%BCndung-und-Nachfolge-(077)/)
  MUST be considered for company business plans.
- RS-6: The document structure proposed by
  [KfW ERP-Förderkredit KMU](https://www.kfw.de/inlandsfoerderung/Unternehmen/Gr%C3%BCndung-und-Nachfolge/F%C3%B6rderprodukte/ERP-F%C3%B6rderkredit-KMU-(365-366)/)
  MUST be considered for company business plans.
- RS-7: The document structure proposed by
  [KfW KfW-Förderkredit großer Mittelstand](https://www.kfw.de/inlandsfoerderung/Unternehmen/Gr%C3%BCndung-und-Nachfolge/F%C3%B6rderprodukte/KfW-F%C3%B6rderkredit-gro%C3%9Fer-Mittelstand-(375-376)/)
  MUST be considered for company business plans.
- RS-8: The document structure proposed by the
  [Bundesministerium für Wirtschaft und Energie (BMWE) existenzgruendungsportal.de > Mediathek > Checklisten und Übersichten: Businessplan](https://www.existenzgruendungsportal.de/SiteGlobals/Forms/Suche/Checklisten/Checklistensuche_Formular.html?resourceId=3c8542a1-1019-4545-8da3-9ec92fbca742&input_=6bbd750a-df1d-47dc-8847-2a27682bb88e&pageLocale=de&templateQueryString=&selectSort=&selectSort.GROUP=1&searchFolder=Businessplan&searchFolder.GROUP=1#form-3c8542a1-1019-4545-8da3-9ec92fbca742)
  MUST be considered for company business plans.
- RS-9: The document structure proposed by
  [gruenderplattform.de > businessplan-leitfaden-gruenderplattform.de_2023.pdf](https://cdn.gruenderplattform.de/gp.kettufy.io/documents/gruenderplattform.de/businessplan-leitfaden-gruenderplattform.de_2023.pdf)
  MUST be considered for business plans. (Note only: The file is referenced by
  [Bundesministerium für Wirtschaft und Energie (BMWE) existenzgruendungsportal.de > So geht's > Businessplan erstellen](https://www.existenzgruendungsportal.de/Navigation/DE/So-gehts/Businessplan/businessplan)
  .)

### Data model

- RD-0: The data injected into the template MUST be defined in a JSON schema
  `template/business-plan-0.1.0.schema.json`. This specification is defined by
  a human. The JSON schema MUST NOT be changed automatically without explicit
  human user confirmation.
- RD-1: The data schema MUST consider and MUST be consistent with the document structure.
  Relates to RS-2.
- RD-2: The JSON schema MUST comply with
  [JSON schema version 2020-12](https://json-schema.org/draft/2020-12).
- RD-3: The JSON schema MUST comply with rules defined in the
  [International Data Spaces Association (IDSA) Rulebook](https://github.com/International-Data-Spaces-Association/IDSA-Rulebook).
- RD-4: The JSON schema MUST comply with the certification requirements of the
  [International Data Spaces (IDS) Certification](https://github.com/International-Data-Spaces-Association/IDS-Certification).
- RD-5: The data schema MUST support localization via a `locale` property in
  `meta` (relates to RI-0). The `locale` property MUST be constrained to an
  enumeration of locale tags in
  [BCP-47](https://www.rfc-editor.org/info/bcp47) `language-REGION` format,
  where the region corresponds to a European country. Great Britain
  (`en-GB`) and Switzerland (`de-CH`, `fr-CH`, `it-CH`) MUST be part of the
  enumeration.
- RD-6: In addition to the European locales of RD-5, `en-US` MUST be
  considered for translation purposes as well, although its region is not a
  European country. It MAY be part of the locale enumeration; if it is
  included, it MUST be treated like any other locale of the enumeration
  (relates to RI-1 and RI-2).
- RD-7: The locale enumeration defined in RD-5 MUST be defined in the JSON
  schema (relates to RD-0). Any change to the enumeration MUST be confirmed
  by the user before it is applied to the JSON schema.
- RD-8: The data schema MUST distinguish business plan types — company
  (`company`), full-time freelancer / solo self-employed (`freelancer-full-time`)
  and part-time (nebenberuflich) freelancer (`freelancer-part-time`) — via a
  `meta.plan-type` property. The set of required (mandatory) top-level
  properties MUST differ per plan type:
  - `company` business plans MUST require the full section set (relates to
    RS-4, RS-5, RS-6, RS-7 and RS-8),
  - `freelancer-full-time` business plans MUST additionally require the
    sections of the fachkundige Stellungnahme (relates to RS-3) and MUST treat
    `partners` as optional,
  - `freelancer-part-time` business plans MUST treat `location`, `operations`
    and `partners` as optional.
  The plan type SHOULD default to `company` when `meta.plan-type` is absent
  so that data files written for schema version 0.1.0 remain valid under
  0.2.0. Any change to the plan-type enumeration or to the per-type required
  sets MUST be confirmed by the user before it is applied to the JSON schema.
  The requirements of RD-8 MUST be defined in the JSON schema
  `template/business-plan-0.2.0.schema.json` (relates to RD-0).

### Content

- RC-0: The template MUST support
  [JSON based data loading](https://typst.app/docs/reference/data-loading/json/)
  for template sections proposed (relates to RS-2) and where it makes sense to
  do so (e.g. related to duplicate data when creating several business plans).
- RC-1: The JSON based data loading MUST use the JSON schema defined in
  RD-0.
- RC-2: The JSON based data loading MUST support the JSON schema version defined
  in RD-2.
- RC-3: The English example data file `template/data_company_en.json` MUST be compliant
  with the JSON schema defined in `template/business-plan-0.1.0.schema.json`.
- RC-4: The German example data file `template/data_company_de.json` MUST be compliant
  with the JSON schema defined in `template/business-plan-0.1.0.schema.json`.
- RC-5: The full-time freelancer example data file
  `template/data_freelancer_full-time.json` MUST be compliant with the JSON
  schema defined in `template/business-plan-0.1.0.schema.json`.
- RC-6: The part-time freelancer example data file
  `template/data_freelancer_part-time.json` MUST be compliant with the JSON
  schema defined in `template/business-plan-0.1.0.schema.json`.

### Layout

- RL-0: Layouts of [typst/templates](https://github.com/typst/templates) SHOULD
  be considered.
- RL-1: Layouts of
  [typst universe (kind=templates, category=office+cv+thesis+report+book+layout)](https://typst.app/universe/search/?kind=templates&category=office+cv+thesis+report+book+layout)
  SHOULD be considered.
- RL-2: The layouts of references related to RS-0 to RS-9 MUST be analyzed.
  The layout MUST be merged, the user MUST be notified about potential
  layout conflicts and the user MUST be asked for confirmation
  before applying any layout related code changes.

### Features

- RF-0: Use [`typst/packages`](https://github.com/typst/packages) as package
  reference when searching for features.
- RF-1: The template MUST support
  [PDF exports](https://typst.app/docs/reference/pdf/#command-line)
  (via the Command Line and the Web App).
- RF-2: The template MUST support PDF version 2.0.
  This requirement extends RF-1.
- RF-3: The template MUST support
  [PDF/UA](https://typst.app/docs/reference/pdf/#pdf-ua).
  This requirement extends RF-1.
- RF-4: The template MUST support
  [PDF/A](https://typst.app/docs/reference/pdf/#pdf-a).
  This requirement extends RF-1.
- RF-5: The template MUST be structured as a Typst package that complies with
  the packaging conventions of
  [typst/packages](https://github.com/typst/packages). In particular, the
  package root MUST contain a valid `typst.toml` manifest with the fields
  required by the package repository (`name`, `version`, `entrypoint`,
  `authors`, `license`, `description` and `compiler`) and MUST be installable
  and usable as a package, e.g. via `@preview` namespace conventions.

### Internationalization (i18n)

The requirements of this section concern the template rendering and its
integration with the locale data defined in the data model (RD-5 to RD-7).

- RI-0: The template MUST support internationalization (i18n) of all
  built-in, human-readable template strings. This includes section titles
  (e.g. "Motivation und Persönlichkeit"), sub-headings, table headers,
  calculated labels (e.g. "Summe", "Gesamtbedarf", "Break-even-Menge") and
  document furniture (e.g. the table of contents title). The locale used for
  this purpose MUST be selectable per data file via the `meta.locale`
  property defined in RD-5.
- RI-1: Section titles MUST NOT be hardcoded in the template code. They MUST
  be resolved from a per-locale title dictionary that is selected by the
  locale enumeration defined in RD-5. Built-in strings MUST NOT be taken from
  the user data files; the user data files remain free of translated template
  strings.
- RI-2: The selected locale MUST also drive Typst's `text.lang` and
  `text.region` settings as well as locale-aware formatting of numbers,
  currencies and dates (e.g. German `1.234,56 €` vs. British `£1,234.56`).
- RI-3: `de-DE` MUST be the default locale. When `meta.locale` is absent, the
  template MUST behave exactly as before this i18n extension (backward
  compatibility with the existing example data files).

## Example

- RE-0: An English example data file `template/data_company_en.json` MUST be generated
  consistent with RC-3.
- RE-1: A German example data file `template/data_company_de.json` MUST be generated
  consistent with RC-4 and consistent with the English baseline RE-0.
- RE-2: A pdf export for the English example data file MUST be generated as
  `template/company_en.pdf`.
- RE-3: A pdf export for the German example data file MUST be generated as
  `template/company_de.pdf`.
- RE-4: A German example data file for full-time freelancer and solo
  self-employed business plans `template/data_freelancer_full-time.json` MUST
  be generated consistent with RC-5 and taking RS-3 into account.
- RE-5: A pdf export for the full-time freelancer example data file (RE-4)
  MUST be generated as `template/freelancer_full-time.pdf`.
- RE-6: A German example data file for part-time (nebenberuflich)
  self-employed business plans `template/data_freelancer_part-time.json` MUST
  be generated consistent with RC-6.
- RE-7: A pdf export for the part-time freelancer example data file (RE-6)
  MUST be generated as `template/freelancer_part-time.pdf`.

## Tooling

- RT-0: The template MUST be compatible with typst version `0.15.1`.
- RT-1: [pdf-writer](https://github.com/typst/pdf-writer) MUST be used for the
  generation of export files in PDF format.
- RT-2: [typstyle](https://github.com/typstyle-rs/typstyle) MUST be used for formatting.
- RT-3: [jsonschema-cli](https://github.com/Stranger6667/jsonschema-rs)
  (Rust CLI of the `jsonschema` crate) MUST be used for the validation of the
  JSON data files (see RC-3, RC-4, RC-5 and RC-6) against the JSON schema
  defined in `template/business-plan-0.1.0.schema.json`.
- RT-4: The consistency of this specification MUST be validated using a LLM.
  In case of inconsistencies the user must be notified and confirm the
  resolution of inconsistencies.
- RT-5: [pdftotext](https://poppler.freedesktop.org/) (Poppler command line
  tool, e.g. from the `poppler-utils` package) MUST be used to verify the
  data mapping between example data files (defined in RE-0, RE-1, RE-4 and
  RE-6) and the corresponding, generated PDF output files (defined in RE-2,
  RE-3, RE-5 and RE-7).
- RT-6: Traceability between this specification and the implementing
  artifacts MUST be maintained in a traceability matrix `TRACEABILITY.md` at
  the repository root. Each requirement defined in this specification MUST be
  either referenced by its implementing artifact (via an annotation
  containing the requirement ID) or classified in `TRACEABILITY.md` as a
  process requirement (satisfied by workflow or analysis, not by code) or as
  verified by tooling or CI. Requirement IDs referenced in artifacts but not
  defined in this specification MUST be treated as errors. The agent skill
  `.agents/skills/typst-template-spec-traceability/` MUST be used for the automated parts
  of this check.
- RT-7: Rust-based command-line tools used in CI (e.g. `jsonschema-cli`, see
  RT-3) MUST be installed from a prebuilt release binary (e.g. the release
  assets of the tool's upstream repository) instead of being compiled from
  source in CI. In particular, `cargo install` MUST NOT be used in CI. The
  binary version SHOULD be pinned to an explicit release tag.

## Continuous Integration (CI)

- RCI-0: A [GitHub Actions workflow](https://docs.github.com/en/actions/concepts/workflows-and-actions/workflows)
  MUST be created and exist.
- RCI-1: The Workflow MUST consider GitHub Workflow stages from repositories
  referenced in RL-0 and RL-1. The code in `.github/workflows/` MUST NOT be
  changed without explicit user confirmation.
- RCI-2: The workflows of references related to RL-0 and RL-1 MUST be analyzed.
  The workflows MUST be merged, the user MUST be notified about potential
  workflow conflicts and the user MUST be asked for confirmation
  before applying any code changes to the workflow related code.
- RCI-3: The GitHub Action
  [typstyle-action](https://github.com/typstyle-rs/typstyle-action) MUST be used.
- RCI-4: The English example pdf (related to RE-2) MUST be uploaded as artifact
  if a commit is tagged.
- RCI-5: The German example pdf (related to RE-3) MUST be uploaded as artifact
  if a commit is tagged.
- RCI-6: A [GitHub Release](https://docs.github.com/en/repositories/releasing-projects-on-github/about-releases)
  MUST be created for the tag if a commit is tagged. The release MUST only be
  created after all preceding CI stages (including PDF content validation,
  RT-5) have succeeded.
- RCI-7: The GitHub Release (RCI-6) MUST attach the example PDF exports as
  release assets: the English and German example PDFs of RE-2 and RE-3 and
  their PDF/A-3b + PDF/UA-1 variants (RF-3, RF-4).
- RCI-8: The full-time freelancer example pdf (related to RE-5) MUST be
  uploaded as artifact if a commit is tagged.
- RCI-9: The GitHub Release (RCI-6) MUST also attach the full-time freelancer
  example PDF of RE-5 and its PDF/A-3b + PDF/UA-1 variant (RF-3, RF-4).
- RCI-10: The part-time freelancer example pdf (related to RE-7) MUST be
  uploaded as artifact if a commit is tagged.
- RCI-11: The GitHub Release (RCI-6) MUST also attach the part-time freelancer
  example PDF of RE-7 and its PDF/A-3b + PDF/UA-1 variant (RF-3, RF-4).
