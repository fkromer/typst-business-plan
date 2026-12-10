// English example document for the business-plan template.
// Compile with:
//   typst compile --root . --pdf-standard 2.0 template/main_en.typ
//   typst compile --root . --pdf-standard a-3b,ua-1 template/main_en.typ

#import "../lib.typ": business-plan, plan-sections

// JSON-based data loading (RC-0, RC-1, RC-2).
#let data = json("data_company_en.json")

#business-plan(data, plan-sections(data))
