---
name: typst-template-spec-pdf-export
description: Generate the business-plan PDF exports from JSON example data with typst — the english example (template/main_en.typ → template/company_en.pdf) and the german example (template/main_de.typ → template/company_de.pdf) in both required profiles (PDF 2.0, and PDF/A-3b + PDF/UA-1), plus the generic recipe for compiling any own data file into a business plan PDF. Use when asked to generate/compile/build the german or english business plan PDF, regenerate the example PDFs (RE-2/RE-3), export a business plan from a data file, or after changing lib.typ, the schema, or example data.
license: MIT
metadata:
  spec-requirements: RE-2, RE-3, RF-1, RF-2, RF-3, RF-4
  invocation: /skill:typst-template-spec-pdf-export
---

# PDF export generation (RE-2/RE-3, RF-1..RF-4)

Invocation: `/skill:typst-template-spec-pdf-export [language]`.

`SPEC.md` requires PDF export support in two mutually exclusive profiles:
PDF 2.0 (RF-2) and PDF/A-3b + PDF/UA-1 (RF-3, RF-4, PDF 1.7 base). The
tracked example artifacts `template/company_en.pdf` and `template/company_de.pdf`
are the PDF/A-3b + PDF/UA-1 exports (maintainer-committed, RE-2/RE-3).

## Workflow

1. **Compile the example documents** (typst 0.15.1, RT-0) with the generic
   build script (run it from anywhere; it resolves the repo root itself). For
   each entry file it compiles both profiles — PDF/A-3b + PDF/UA-1 (RF-3,
   RF-4) into the tracked artifact next to the entry file, PDF 2.0 (RF-2)
   into a scratch dir inside the repo root, because a snap-installed typst
   cannot write outside the project root — and verifies the profile headers
   (`%PDF-1.7` vs. `%PDF-2.0`):
   ```sh
   python3 .agents/skills/typst-template-spec-pdf-export/scripts/build_pdfs.py \
       template/main_en.typ template/main_de.typ
   ```
   The scratch dir is deleted afterwards automatically; never commit scratch
   outputs. Useful options: `--root DIR` (directory containing `lib.typ`,
   default: repo root), `--scratch-dir DIR`, `--keep-scratch`.
2. **Review the script output**: it reports one `OK`/`FAILED` line per entry
   file and profile, including the verified header bytes, and exits non-zero
   on any failure.
3. **Validate content** against the data files with the companion skill:
   run `typst-template-spec-pdf-export-validation` (script:
   `.agents/skills/typst-template-spec-pdf-export-validation/scripts/validate_pdf.py`).
4. **Report** which profiles were generated for which language, the PDF
   headers, and the validation result.

## Generic recipe: own data file → business plan PDF

Any data file compliant with
`template/business-plan-0.1.0.schema.json` (see `meta.locale` for the
document language) can be compiled by creating a small wrapper `.typ` file
next to the data file (see `template/main_en.typ` / `template/main_de.typ`):

```typst
#import "../lib.typ": business-plan, plan-sections

#let data = json("data_xx.json")

#business-plan(data, plan-sections(data))
```

Then compile it like the examples (step 1) with the same script, using
`--root` pointing at the directory that contains `lib.typ`:
```sh
python3 .agents/skills/typst-template-spec-pdf-export/scripts/build_pdfs.py \
    --root <dir-with-lib.typ> path/to/main_xx.typ
```

To add a new *example* document to the repository (e.g. a third language),
the SPEC and CI need extending first — ask the user for confirmation
(RD-0, RCI-1).
