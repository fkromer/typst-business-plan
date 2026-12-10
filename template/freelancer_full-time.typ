// Full-time freelancer example document (Gründungszuschuss, RS-3) for the
// business-plan template. Compile with:
//   typst compile --root . --pdf-standard 2.0 template/freelancer_full-time.typ
//   typst compile --root . --pdf-standard a-3b,ua-1 template/freelancer_full-time.typ

#import "../lib.typ": business-plan, plan-sections

// JSON-based data loading (RC-0, RC-1, RC-2).
#let data = json("data_freelancer_full-time.json")

#business-plan(data, plan-sections(data))
