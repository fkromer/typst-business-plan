# Specification

This specification is the single source of truth for the development and
maintenance of this `typst` template and defines:

- structure,
- content,
- layout,
- features.

In addition this specification defines features related:

- tooling and
- Continuous Integration (CI).

## Requirements

This specification uses
[RFC2119 key words](https://www.rfc-editor.org/info/rfc2119/)
`MUST`, `MUST NOT`, `SHOULD` and `SHOULD NOT` to define requirement priorities.
Non-requirements (`MUST NOT`, `SHOULD NOT`) may be included by intent to
prevent hallucinations. Depending on the used model capabilities this
usually helps in improving the quality of generated results.

### Structure

- RS-0: Structure proposed by
  [wir-gruenden-in-deutschland.de](https://www.wir-gruenden-in-deutschland.de/en/planning-your-business/the-business-plan)
  MUST be considered.
- RS-1: Structure proposed by
  [ihk.de](https://www.ihk.de/blueprint/servlet/resource/blob/1278838/8cf6919421bff5ddcf136c6b0e929bca/businessplan-checklisten-beschreibbar--data.pdf)
  MUST be considered.
- RS-2: The structure of proposals referenced in RS-0 and RS-1 MUST be analyzed.
  The structures MUST be merged, the user MUST be notify about potential
  structural conflicts and the user MUST be asked for confirmation
  before applying any structure related code changes.

### Content

- RC-0: The template MUST support
  [JSON based data loading](https://typst.app/docs/reference/data-loading/json/)
  for template sections proposed (relates to RS-2) and where it makes sense to
  do so (e.g. related to duplicate data when creating several business plans).

### Layout

- RL-0: Layouts of [typst/templates](https://github.com/typst/templates) SHOULD
  be considered.
- RL-1: Layouts of
  [typst universe (kind=templates, category=office+cv+thesis+report+book+layout)](https://typst.app/universe/search/?kind=templates&category=office+cv+thesis+report+book+layout)
  SHOULD be considered.
- RL-2: The layouts of references related to RS-0 and RS-1 MUST be analyzed.
  The layout MUST be merged, the user MUST be notify about potential
  layout conflicts and the user MUST be asked for confirmation
  before applying any layout related code changes.

### Features

- RF-0: Use [`typst/packages`](https://github.com/typst/packages) as package
  reference when searching for features.
- RF-1: The template MUST support
  [PDF exports](https://typst.app/docs/reference/pdf/#command-line)
  (via the Command Line and the Web App).
- RF-2: The template MUST support PDF version 2.0.
  This requirement extends RF-2.
- RF-3: The template MUST support
  [PDF/UA](https://typst.app/docs/reference/pdf/#pdf-ua).
  This requirement extends RF-1.
- RF-4: The template MUST support
  [PDF/A](https://typst.app/docs/reference/pdf/#pdf-a).
  This requirement extends RF-1.

## Tooling

- RT-0: [pdf-writer](https://github.com/typst/pdf-writer) MUST be used for the
  validation of export generation in PDF format.
- RT-1: [typstyle](https://github.com/typstyle-rs/typstyle) MUST be used for formatting.

## Continuous Integration (CI)

- RCI-0: 1 [GitHub Action Workflow](https://docs.github.com/en/actions/concepts/workflows-and-actions/workflows)
  MUST be created and exist.
- RCI-1: The Workflow MUST consider stages from repositories referenced in RL-0
  and RL-1.
- RCI-2: The workflows of references related to RS-0 and RS-1 MUST be analyzed.
  The workflows MUST be merged, the user MUST be notify about potential
  workflow conflicts and the user MUST be asked for confirmation
  before applying any code changes to the workflow related code.
- RCI-3: The GitHub Action
  [typstyle-action](https://github.com/typstyle-rs/typstyle-action) MUST be used.
