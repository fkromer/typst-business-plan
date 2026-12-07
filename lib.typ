// business-plan — a Typst template for German business plans
//
// All content is loaded from JSON (RC-0, RC-1, RC-2; see
// template/data_en.json and template/data_de.json, validated against
// template/business-plan-0.1.0.schema.json).
//
// Localization (SPEC.md RD-5 to RD-7, RI-0 to RI-3): built-in strings
// (section titles, labels) are resolved from per-locale translation tables
// selected by `meta.locale` (BCP-47, default "de-DE"). German and English
// are fully translated; other supported locales fall back to the de-DE
// table (add further tables in `_translation` to extend coverage).

#let accent = rgb("#1f4e79")
#let accent-light = rgb("#deeaf6")
#let muted = luma(90)

// ---------------------------------------------------------------------------
// Internationalization: translation tables
// ---------------------------------------------------------------------------

/// German translation table (default locale de-DE).
#let _t-de = (
  sections: (
    "executive-summary": [Executive Summary],
    "motivation": [Motivation und Persönlichkeit],
    "business-idea": [Geschäftsidee],
    "founders": [Gründer und Management],
    "market": [Markteinschätzung und Zielgruppe],
    "competition": [Wettbewerbsanalyse],
    "location": [Standort],
    "marketing": [Marketing und Vertrieb],
    "operations": [Produktion und Organisation],
    "partners": [Geschäftsverbindungen],
    "legal-form": [Rechtsform],
    "outlook": [Zukunftsaussichten],
    "financing": [Finanzplanung],
    "profitability": [Rentabilitätsvorschau],
    "liquidity-plan": [Liquiditätsplan],
    "private-costs": [Private Kosten],
    "appendix": [Anhang],
  ),
  labels: (
    key-figure: [Kennzahl],
    value: [Wert],
    chances: [Chancen],
    risks: [Risiken],
    background: [Werdegang],
    qualifications: [Qualifikationen],
    commercial-skills: [Kaufmännische Kenntnisse],
    industry-experience: [Branchenerfahrung],
    capital-requirements: [Kapitalbedarfsplan],
    total-capital: [Gesamtbedarf],
    financing-plan: [Finanzierungsplan],
    total-equity: [Summe Eigenmittel],
    total-debt: [Summe Fremdmittel],
    funding: [Fördermöglichkeiten],
    total: [Summe],
    amounts-in: [Beträge in],
    receipts: [Einnahmen],
    expenditures: [Ausgaben],
    total-receipts: [Summe Einnahmen],
    total-expenditures: [Summe Ausgaben],
    balance: [Saldo (Einnahmen − Ausgaben)],
    opening-balance: [Bestand am Monatsanfang],
    closing-balance: [Kontostand (Monatsende)],
    factor: [Einflussfaktor],
    weight: [Gew.],
    total-points: [Summe der Punkte],
    rank: [Rang],
    break-even-analysis: [Break-even-Analyse],
    min-revenue: [Mindestumsatzberechnung (Break-even-Analyse)],
    fixed-costs: [Fixkosten],
    price-per-unit: [Preis pro Einheit],
    variable-costs: [Variable Kosten pro Einheit],
    contribution-margin: [Deckungsbeitrag pro Einheit],
    break-even-qty: [Break-even-Menge],
    break-even-revenue: [Break-even-Umsatz],
    units: [Stück],
    no-margin-warning: [Achtung: Der Deckungsbeitrag pro Einheit ist nicht positiv – keine Break-even-Berechnung möglich.],
  ),
  toc: [Inhaltsverzeichnis],
)

/// English translation table (en-GB, en-US, en-IE, …).
#let _t-en = (
  sections: (
    "executive-summary": [Executive Summary],
    "motivation": [Motivation and Personality],
    "business-idea": [Business Idea],
    "founders": [Founders and Management],
    "market": [Market Assessment and Target Group],
    "competition": [Competitive Analysis],
    "location": [Location],
    "marketing": [Marketing and Sales],
    "operations": [Production and Organisation],
    "partners": [Business Partnerships],
    "legal-form": [Legal Form],
    "outlook": [Future Prospects],
    "financing": [Financial Planning],
    "profitability": [Profitability Forecast],
    "liquidity-plan": [Liquidity Plan],
    "private-costs": [Private Costs],
    "appendix": [Appendix],
  ),
  labels: (
    key-figure: [Metric],
    value: [Value],
    chances: [Opportunities],
    risks: [Risks],
    background: [Background],
    qualifications: [Qualifications],
    commercial-skills: [Commercial Skills],
    industry-experience: [Industry Experience],
    capital-requirements: [Capital Requirements Plan],
    total-capital: [Total Capital Required],
    financing-plan: [Financing Plan],
    total-equity: [Total Equity],
    total-debt: [Total Debt],
    funding: [Funding Opportunities],
    total: [Total],
    amounts-in: [Amounts in],
    receipts: [Receipts],
    expenditures: [Expenditures],
    total-receipts: [Total Receipts],
    total-expenditures: [Total Expenditures],
    balance: [Balance (Receipts − Expenditures)],
    opening-balance: [Balance at the Start of the Month],
    closing-balance: [Account Balance (End of Month)],
    factor: [Factor],
    weight: [Weight],
    total-points: [Total Points],
    rank: [Rank],
    break-even-analysis: [Break-even Analysis],
    min-revenue: [Minimum Revenue Calculation (Break-even Analysis)],
    fixed-costs: [Fixed Costs],
    price-per-unit: [Price per Unit],
    variable-costs: [Variable Costs per Unit],
    contribution-margin: [Contribution Margin per Unit],
    break-even-qty: [Break-even Quantity],
    break-even-revenue: [Break-even Revenue],
    units: [units],
    no-margin-warning: [Warning: The contribution margin per unit is not positive – break-even calculation is not possible.],
  ),
  toc: [Table of Contents],
)

/// Resolves the translation table for a locale tag. Falls back by language,
/// then to German (de-DE, the template's default locale).
#let _translation(locale) = {
  let lang = locale.split("-").first()
  if lang == "de" { _t-de } else if lang == "en" { _t-en } else { _t-de }
}

// ---------------------------------------------------------------------------
// Locale-aware number, currency and language formatting
// ---------------------------------------------------------------------------

/// Group and decimal separators per locale. Swiss Liechtenstein German uses
/// apostrophe grouping, English uses ","/"." and other languages fall back
/// to a narrow no-break space with decimal comma.
#let _num-separators(locale) = {
  if locale == "de-CH" or locale == "de-LI" {
    ("'", ".")
  } else if locale.split("-").first() == "en" {
    (",", ".")
  } else if locale.split("-").first() == "de" {
    (".", ",")
  } else {
    ("\u{202f}", ",")
  }
}

#let _group(s, sep) = {
  if s.len() > 3 {
    _group(s.slice(0, s.len() - 3), sep) + sep + s.slice(s.len() - 3)
  } else {
    s
  }
}

/// Currency symbols per region; regions not listed default to the euro.
#let _currency-symbols = (
  "CH": "CHF",
  "LI": "CHF",
  "GB": "£",
  "US": "$",
  "DK": "kr",
  "SE": "kr",
  "NO": "kr",
  "IS": "kr",
  "FO": "kr",
  "PL": "zł",
  "CZ": "Kč",
  "HU": "Ft",
  "RO": "lei",
  "BG": "лв.",
  "TR": "₺",
  "UA": "₴",
  "RS": "дин.",
  "MK": "ден",
  "AL": "L",
  "BY": "Br",
  "RU": "₽",
)

/// Currency symbol for the locale's region.
#let currency-symbol(locale) = {
  let region = if locale.contains("-") { locale.split("-").last() } else { "" }
  if region in _currency-symbols { _currency-symbols.at(region) } else { "€" }
}

/// Formats a number using the locale's conventions.
#let format-number(x, locale: "de-DE") = {
  if type(x) == int or type(x) == float {
    let (group-sep, decimal-sep) = _num-separators(locale)
    let neg = x < 0
    let abs = calc.abs(x)
    let whole = calc.floor(abs)
    let frac = calc.round((abs - whole) * 100)
    let frac-str = if frac == 0 {
      ""
    } else {
      let f = int(frac)
      decimal-sep + if f < 10 { "0" + str(f) } else { str(f) }
    }
    (if neg { "-" } else { "" }) + _group(str(int(whole)), group-sep) + frac-str
  } else {
    [#x]
  }
}

/// Formats a number as a currency amount for the given locale.
#let format-money(x, locale: "de-DE") = if type(x) == int or type(x) == float {
  format-number(x, locale: locale) + "\u{a0}" + currency-symbol(locale)
} else {
  [#x]
}

/// Backward-compatible German-formatting aliases.
#let de-number(x) = format-number(x, locale: "de-DE")
#let de-money(x) = format-money(x, locale: "de-DE")

/// Resolves the effective locale of a data dictionary ("de-DE" if absent).
#let effective-locale(data) = if "locale" in data.meta {
  data.meta.locale
} else {
  "de-DE"
}

// ---------------------------------------------------------------------------
// Generic content renderer (maps JSON structures to markup)
// ---------------------------------------------------------------------------

/// Renders a generic table from a JSON dictionary with `header` and `rows`.
#let data-table(t) = table(
  columns: t.header.len(),
  stroke: 0.5pt + accent.lighten(40%),
  fill: (x, y) => if y == 0 { accent-light },
  table.header(..t.header.map(h => text(weight: "bold")[#h])),
  ..t.rows.map(row => row.map(cell => [#cell])).flatten(),
)

/// Renders arbitrary JSON-derived content: strings, lists of strings,
/// or dictionaries with `text`, `bullets` and/or `table` keys.
#let content(c) = {
  if c == none {
    []
  } else if type(c) == str {
    [#c]
  } else if type(c) == int or type(c) == float {
    [#c]
  } else if type(c) == array {
    list(..c.map(item => content(item)))
  } else if type(c) == dictionary {
    let parts = ()
    if "text" in c {
      parts += ([#c.text],)
    }
    if "bullets" in c {
      parts += (list(..c.bullets.map(x => content(x))),)
    }
    if "table" in c {
      parts += (data-table(c.table),)
    }
    parts.join(v(0.5em))
  } else {
    []
  }
}

// ---------------------------------------------------------------------------
// Financial tables
// ---------------------------------------------------------------------------

#let _num-sum(vals) = (
  vals.filter(v => type(v) == int or type(v) == float).sum(default: 0)
)

/// Renders a labelled two-column finance table from a JSON dictionary
/// mapping labels to amounts. A bold total row is appended.
#let finance-table(items, total-label: [Summe], locale: "de-DE") = {
  table(
    columns: (1fr, auto),
    stroke: 0.5pt + accent.lighten(40%),
    ..items
      .pairs()
      .map(((k, v)) => ([#k], align(right, format-money(v, locale: locale))))
      .flatten(),
    table.hline(stroke: 1pt + accent),
    text(weight: "bold")[#total-label],
    align(right, text(weight: "bold", format-money(
      _num-sum(items.values()),
      locale: locale,
    ))),
  )
}

/// Renders the capital requirements plan (Kapitalbedarfsplan) with grouped
/// asset categories and a grand total, as proposed by the IHK checklist.
#let capital-requirements(kb, locale: "de-DE") = {
  let t = _translation(locale)
  let groups = kb.pairs().filter(p => type(p.at(1)) == dictionary)
  let total = groups.map(p => _num-sum(p.at(1).values())).sum()
  table(
    columns: (1fr, auto),
    stroke: 0.5pt + accent.lighten(40%),
    ..groups
      .map(((name, items)) => (
        table.header(
          table.cell(fill: accent-light, text(weight: "bold")[#name]),
          table.cell(fill: accent-light, align(right, text(
            weight: "bold",
            format-money(_num-sum(items.values()), locale: locale),
          ))),
        ),
        ..items
          .pairs()
          .map(((k, v)) => (
            [#k],
            align(right, format-money(v, locale: locale)),
          ))
          .flatten(),
      ))
      .flatten(),
    table.hline(stroke: 1pt + accent),
    text(weight: "bold")[#t.labels.total-capital],
    align(right, text(weight: "bold", format-money(total, locale: locale))),
  )
}

/// Renders a multi-year table. If `percent` is true, each amount is also
/// shown as a percentage of the first row (revenue), as suggested by the
/// IHK profitability forecast.
#let planned-table(
  rows,
  years,
  percent: false,
  label-col: auto,
  locale: "de-DE",
) = {
  let t = _translation(locale)
  let revenue = _num-sum(rows.first().slice(1))
  let pct(v) = {
    if not percent or revenue == 0 or type(v) != int and type(v) != float {
      []
    } else {
      align(right, text(
        size: 8pt,
        fill: muted,
        format-number(calc.round(v / revenue * 1000) / 10, locale: locale)
          + "\u{a0}%",
      ))
    }
  }
  let colcount = 1 + years.len() * (if percent { 2 } else { 1 })
  table(
    columns: (if label-col == auto { 1fr } else { label-col },)
      + years.map(y => (auto,) * (if percent { 2 } else { 1 })).flatten(),
    stroke: 0.5pt + accent.lighten(40%),
    fill: (x, y) => if y == 0 { accent-light },
    table.header(
      text(weight: "bold")[#t.labels.amounts-in\u{a0}#currency-symbol(locale)],
      ..years
        .map(y => if percent {
          (align(right, text(weight: "bold")[#y]), [])
        } else {
          (align(right, text(weight: "bold")[#y]),)
        })
        .flatten(),
    ),
    ..rows
      .map(row => {
        let label = row.first()
        let head = type(label) == str and label.starts-with("=")
        let shown = if head { label.slice(1).trim() } else { label }
        let vals = row.slice(1)
        (
          text(weight: if head { "bold" } else { "regular" })[#shown],
          ..vals
            .map(v => if percent {
              (
                align(right, if head {
                  strong(format-number(v, locale: locale))
                } else {
                  format-number(v, locale: locale)
                }),
                pct(v),
              )
            } else {
              (
                align(right, if head {
                  strong(format-number(v, locale: locale))
                } else {
                  format-number(v, locale: locale)
                }),
              )
            })
            .flatten(),
        )
      })
      .flatten(),
  )
}

/// Renders the break-even analysis from `fixed-costs`, `price-per-unit` and
/// `variable-cost-per-unit`.
#let break-even(be, locale: "de-DE") = {
  let t = _translation(locale)
  let fc = be.fixed-costs
  let p = be.price-per-unit
  let v = be.variable-cost-per-unit
  let margin = p - v
  if margin <= 0 {
    text(fill: rgb("#a00000"))[#t.labels.no-margin-warning]
  } else {
    let qty = calc.ceil(fc / margin)
    let rev = qty * p
    if "note" in be {
      [#be.note]
    }
    table(
      columns: (1fr, auto),
      stroke: 0.5pt + accent.lighten(40%),
      fill: (x, y) => if y == 0 { accent-light },
      table.header(text(weight: "bold")[#t.labels.break-even-analysis], []),
      [#t.labels.fixed-costs],
      align(right, format-money(fc, locale: locale)),
      [#t.labels.price-per-unit],
      align(right, format-money(p, locale: locale)),
      [#t.labels.variable-costs],
      align(right, format-money(v, locale: locale)),
      [#t.labels.contribution-margin],
      align(right, format-money(margin, locale: locale)),
      table.hline(stroke: 1pt + accent),
      text(weight: "bold")[#t.labels.break-even-qty],
      align(right, text(weight: "bold", [
        #format-number(qty, locale: locale)\u{a0}#t.labels.units
      ])),
      text(weight: "bold")[#t.labels.break-even-revenue],
      align(right, text(weight: "bold", format-money(rev, locale: locale))),
    )
  }
}

/// Renders the liquidity plan (Liquiditätsplan) with monthly columns,
/// row/column sums, saldo and running account balance.
#let liquidity-plan(liq, locale: "de-DE") = {
  let t = _translation(locale)
  let months = liq.months
  let opening = if "opening-balance" in liq { liq.opening-balance } else { 0 }
  let rows-of(items) = items.map(entry => (entry.label, entry.values))
  let col-sums(rows) = {
    let n = months.len()
    range(n).map(i => rows.map(r => r.at(1).at(i, default: 0)).sum())
  }
  let einnahmen = rows-of(liq.einnahmen)
  let ausgaben = rows-of(liq.ausgaben)
  let e-sums = col-sums(einnahmen)
  let a-sums = col-sums(ausgaben)
  let saldo = range(months.len()).map(i => e-sums.at(i) - a-sums.at(i))
  let balance = range(months.len()).map(i => (
    opening + saldo.slice(0, i + 1).sum()
  ))

  let row(label, vals, emph: false) = {
    let nums = vals.filter(v => type(v) == int or type(v) == float)
    (
      if emph { text(weight: "bold")[#label] } else { [#label] },
      ..vals.map(v => align(right, if emph {
        strong(format-number(v, locale: locale))
      } else {
        format-number(v, locale: locale)
      })),
      align(right, if emph {
        strong(format-number(_num-sum(nums), locale: locale))
      } else {
        format-number(_num-sum(nums), locale: locale)
      }),
    )
  }
  let section-row(label) = table.header(
    table.cell(fill: accent-light, text(weight: "bold")[#label]),
    ..months.map(_ => table.cell(fill: accent-light, [])),
    table.cell(fill: accent-light, []),
  )

  show table: set text(size: 8pt)
  table(
    columns: (2.8cm,) + months.map(_ => auto) + (auto,),
    stroke: 0.5pt + accent.lighten(40%),
    table.header(
      text(weight: "bold")[#t.labels.amounts-in\u{a0}#currency-symbol(locale)],
      ..months.map(m => align(right, text(weight: "bold")[#m])),
      align(right, text(weight: "bold")[#t.labels.total]),
    ),
    section-row(t.labels.receipts),
    ..einnahmen.map(r => row(r.at(0), r.at(1))).flatten(),
    ..row(t.labels.total-receipts, e-sums, emph: true),
    section-row(t.labels.expenditures),
    ..ausgaben.map(r => row(r.at(0), r.at(1))).flatten(),
    ..row(t.labels.total-expenditures, a-sums, emph: true),
    table.hline(stroke: 1pt + accent),
    ..row(t.labels.balance, saldo, emph: true),
    ..row(
      t.labels.opening-balance,
      range(months.len()).map(i => if i == 0 {
        opening
      } else {
        balance.at(i - 1)
      }),
    ),
    ..row(t.labels.closing-balance, balance, emph: true),
  )
}

/// Renders the location scoring matrix (Standortbewertung) of the IHK
/// checklist: weighted factors scored per location option.
#let location-matrix(loc, locale: "de-DE") = {
  let t = _translation(locale)
  let options = loc.options
  let factors = loc.factors
  let points(f) = f.ratings.map(r => f.weight * r)
  let totals = range(options.len()).map(j => factors
    .map(f => points(f).at(j, default: 0))
    .sum())
  let best = calc.max(..totals)
  show table: set text(size: 9pt)
  table(
    columns: (1fr, auto) + options.map(_ => (auto, auto)).flatten(),
    stroke: 0.5pt + accent.lighten(40%),
    fill: (x, y) => if y == 0 { accent-light },
    table.header(
      text(weight: "bold")[#t.labels.factor],
      text(weight: "bold")[#t.labels.weight],
      ..options.map(o => table.cell(colspan: 2, align(center, text(
        weight: "bold",
      )[#o]))),
    ),
    ..factors
      .map(f => (
        [#f.factor],
        align(right, [#f.weight]),
        ..range(f.ratings.len())
          .map(j => (
            align(right, [#f.ratings.at(j)]),
            align(right, [#(points(f).at(j))]),
          ))
          .flatten(),
      ))
      .flatten(),
    table.hline(stroke: 1pt + accent),
    text(weight: "bold")[#t.labels.total-points],
    [],
    ..totals
      .map(sum => (
        align(right, strong(format-number(sum, locale: locale))),
        [],
      ))
      .flatten(),
    text(weight: "bold")[#t.labels.rank],
    [],
    ..totals
      .map(sum => (
        align(right, format-number(
          if sum == best { 1 } else { 2 },
          locale: locale,
        )),
        [],
      ))
      .flatten(),
  )
}

// ---------------------------------------------------------------------------
// Section renderers (JSON driven)
// ---------------------------------------------------------------------------

#let section(title, body) = {
  heading(level: 1, title)
  v(0.4em)
  body
}

#let executive-summary(d, locale: "de-DE") = {
  let t = _translation(locale)
  if "text" in d { [#d.text] }
  if "key-figures" in d {
    v(0.6em)
    table(
      columns: (1fr, auto),
      stroke: 0.5pt + accent.lighten(40%),
      fill: (x, y) => if y == 0 { accent-light },
      table.header(
        text(weight: "bold")[#t.labels.key-figure],
        align(right, text(weight: "bold")[#t.labels.value]),
      ),
      ..d
        .key-figures
        .pairs()
        .map(((k, v)) => (
          [#k],
          align(right, format-money(v, locale: locale)),
        ))
        .flatten(),
    )
  }
  if "chances" in d {
    v(0.6em)
    text(weight: "bold")[#t.labels.chances]
    list(..d.chances.map(x => content(x)))
  }
  if "risks" in d {
    v(0.6em)
    text(weight: "bold")[#t.labels.risks]
    list(..d.risks.map(x => content(x)))
  }
}

#let founders(d, locale: "de-DE") = {
  let t = _translation(locale)
  if "text" in d { [#d.text] }
  for person in d.team {
    block(
      breakable: false,
      {
        v(0.6em)
        text(weight: "bold", size: 12pt, fill: accent)[#person.name]
        v(0.1em)
        text(style: "italic")[#person.role]
        v(0.4em)
        if "background" in person {
          [#text(weight: "bold", t.labels.background): #person.background\ ]
        }
        if "qualifications" in person {
          [#text(weight: "bold", t.labels.qualifications): #person.qualifications]
        }
      },
    )
  }
  if "commercial-skills" in d {
    v(0.4em)
    [#text(weight: "bold", t.labels.commercial-skills): #d.commercial-skills]
  }
  if "industry-experience" in d {
    v(0.4em)
    [#text(weight: "bold", t.labels.industry-experience): #d.industry-experience]
  }
}

#let financing(d, locale: "de-DE") = {
  let t = _translation(locale)
  if "text" in d { [#d.text] }
  if "capital-requirements" in d {
    heading(level: 2, t.labels.capital-requirements)
    capital-requirements(d.capital-requirements, locale: locale)
  }
  if "financing-plan" in d {
    heading(level: 2, t.labels.financing-plan)
    let fp = d.financing-plan
    if "equity" in fp {
      finance-table(
        fp.equity,
        total-label: t.labels.total-equity,
        locale: locale,
      )
    }
    if "debt" in fp {
      v(0.6em)
      finance-table(fp.debt, total-label: t.labels.total-debt, locale: locale)
    }
  }
  if "funding" in d {
    heading(level: 2, t.labels.funding)
    content(d.funding)
  }
}

#let profitability(d, locale: "de-DE") = {
  let t = _translation(locale)
  if "text" in d { [#d.text] }
  if "planned-table" in d {
    planned-table(
      d.planned-table.rows,
      d.planned-table.years,
      percent: true,
      locale: locale,
    )
  }
  if "break-even" in d {
    heading(level: 2, t.labels.min-revenue)
    break-even(d.break-even, locale: locale)
  }
}

// ---------------------------------------------------------------------------
// Section plan (canonical merged order)
// ---------------------------------------------------------------------------

/// Renders all sections in the canonical merged order of
/// wir-gruenden-in-deutschland.de and the IHK checklist.
/// Each key of `data` (except `meta`) maps to one section. Section titles
/// are resolved from the translation table of `meta.locale` (RI-1).
#let plan-sections(data) = {
  let d = data
  let locale = effective-locale(d)
  let t = _translation(locale)
  let s(title, body) = section(title, body)
  (
    // Teil A – Kurzfassung (IHK)
    s(t.sections.at("executive-summary"), executive-summary(
      d.executive-summary,
      locale: locale,
    )),
    // wir-gruenden: motivation; IHK: Gründerperson/-en
    s(t.sections.at("motivation"), content(d.motivation)),
    s(t.sections.at("business-idea"), content(d.business-idea)),
    s(t.sections.at("founders"), founders(d.founders, locale: locale)),
    s(t.sections.at("market"), content(d.market)),
    s(t.sections.at("competition"), content(d.competition)),
    s(t.sections.at("location"), {
      content(d.location.text)
      if "matrix" in d.location {
        location-matrix(d.location.matrix, locale: locale)
      }
    }),
    s(t.sections.at("marketing"), content(d.marketing)),
    s(t.sections.at("operations"), content(d.operations)),
    s(t.sections.at("partners"), content(d.partners)),
    s(t.sections.at("legal-form"), content(d.legal-form)),
    s(t.sections.at("outlook"), content(d.outlook)),
    // Teil B – Finanzplanung (IHK Kapitalbedarfsplan/Finanzierungsplan)
    s(t.sections.at("financing"), financing(d.financing, locale: locale)),
    s(t.sections.at("profitability"), profitability(
      d.profitability,
      locale: locale,
    )),
    s(t.sections.at("liquidity-plan"), liquidity-plan(
      d.liquidity-plan,
      locale: locale,
    )),
    // wir-gruenden: cost of living; IHK: Privatausgaben
    s(t.sections.at("private-costs"), planned-table(
      d.private-costs.rows,
      d.private-costs.years,
      locale: locale,
    )),
    // Teil C – Anhang (IHK)
    s(t.sections.at("appendix"), content(d.appendix)),
  ).join()
}

// ---------------------------------------------------------------------------
// Document shell
// ---------------------------------------------------------------------------

#let running-header = context {
  let page = here().page()
  // Only real section headings; the outline's generated title heading is
  // queryable as a level-1 heading with `outlined: false` and must be
  // excluded from the running header.
  let heads = query(heading.where(level: 1)).filter(h => h.outlined != false)
  if heads.len() == 0 {
    return
  }
  // Show the section that starts on this page; on continuation pages the
  // section in effect (the last one started before this page).
  let on-page = heads.filter(h => h.location().page() == page)
  let h = if on-page.len() > 0 {
    on-page.first()
  } else {
    let prev = heads.filter(h => h.location().page() < page)
    if prev.len() == 0 {
      return
    }
    prev.last()
  }
  align(right, text(size: 9pt, fill: muted, h.body))
}

#let title-page(meta) = {
  set page(header: none, footer: none)
  set align(center + horizon)
  v(1fr)
  text(size: 28pt, weight: "bold", fill: accent)[#meta.title]
  if "subtitle" in meta {
    v(0.6em)
    text(size: 16pt)[#meta.subtitle]
  }
  v(2em)
  line(length: 40%, stroke: 1pt + accent)
  if "author" in meta {
    v(2em)
    text(size: 12pt)[
      #if type(meta.author) == array {
        meta.author.join([, ])
      } else {
        [#meta.author]
      }
    ]
  }
  if "date" in meta {
    v(0.4em)
    text(size: 11pt, fill: muted)[#meta.date]
  }
  v(1fr)
}

/// The main template function. `data` is the parsed JSON content dictionary,
/// `body` is the document body (use `plan-sections(data)` for the canonical
/// section plan).
#let business-plan(data, body) = {
  let meta = data.meta
  let locale = effective-locale(data)
  let parts = locale.split("-")
  let lang = parts.first()
  let region = if parts.len() > 1 { parts.last() } else { none }
  let t = _translation(locale)
  set document(
    title: meta.title,
    author: if type(meta.author) == array {
      meta.author.map(a => str(a))
    } else {
      (str(meta.author),)
    },
  )
  set page(
    paper: "a4",
    margin: (top: 2.5cm, bottom: 2.5cm, left: 2.5cm, right: 2.5cm),
    numbering: "1 / 1",
    header: block(width: 100%, below: 0pt, running-header)
      + v(-1.5em)
      + line(length: 100%, stroke: 0.5pt + accent.lighten(50%)),
    footer: align(center, context text(
      size: 9pt,
      fill: muted,
      counter(page).display("1 / 1"),
    )),
  )
  // Locale-driven language settings (RI-2)
  set text(font: "Libertinus Serif", size: 11pt, lang: lang, region: region)
  set par(justify: true, leading: 0.65em)
  set heading(numbering: (..nums) => nums.pos().map(str).join(".") + "\u{a0}")
  show heading.where(level: 1): it => {
    pagebreak(weak: true)
    text(fill: accent, size: 20pt, weight: "bold", it)
    v(0.2em)
    line(length: 100%, stroke: 1pt + accent)
    v(0.6em)
  }
  show heading.where(level: 2): it => {
    text(fill: accent, size: 14pt, weight: "bold", it)
    v(0.3em)
  }
  show table: set text(size: 10pt)
  show list: set par(justify: false)

  title-page(meta)
  pagebreak()

  outline(title: t.toc, depth: 1)
  pagebreak()

  body
}
