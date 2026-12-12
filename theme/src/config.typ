// Runtime configuration for the public Technical Brief theme.

#let standard-canvas = (width: 19.2cm, height: 10.8cm)
#let wide-canvas = (width: 30cm, height: 10cm)

#let _assert-length(name, value) = {
  assert(type(value) == length and value > 0pt, message: name + " must be a positive length")
}

#let canvas(width: standard-canvas.width, height: standard-canvas.height, profile: "auto") = {
  _assert-length("canvas.width", width)
  _assert-length("canvas.height", height)
  assert(profile in ("auto", "standard", "wide"), message: "canvas.profile must be auto, standard, or wide")
  let resolved = if profile == "auto" {
    if width / height >= 2.25 { "wide" } else { "standard" }
  } else {
    profile
  }
  (width: width, height: height, profile: resolved)
}

#let palette(
  navy: rgb("#07152B"),
  paper: rgb("#FBFCFE"),
  ink: rgb("#162033"),
  muted: rgb("#667386"),
  border: rgb("#E0E7F0"),
  pale: rgb("#F5F8FD"),
  success: rgb("#246044"),
  caution: rgb("#805313"),
  danger: rgb("#A52D28"),
  outcome: auto,
  accents: (
    rgb("#2155B5"), rgb("#526486"), rgb("#246B72"), rgb("#5D4D84"),
    rgb("#42556F"), rgb("#3C6580"), rgb("#67566D"), rgb("#4D5D69"),
  ),
) = {
  assert(accents.len() >= 1, message: "palette.accents must contain at least one color")
  let primary = accents.first()
  (navy: navy, paper: paper, ink: ink, muted: muted, border: border, pale: pale, accents: accents,
    roles: (primary: primary, neutral: muted, success: success, caution: caution, danger: danger,
      outcome: if outcome == auto { primary.darken(18%) } else { outcome }))
}

#let typography(
  body-fonts: ("Source Han Sans SC", "Noto Sans CJK SC", "PingFang SC"),
  code-fonts: ("JetBrains Mono",),
  body-size: 9.2pt,
  slide-title-size: 18pt,
  deck-title-size: 28pt,
) = {
  assert(body-fonts.len() >= 1, message: "typography.body-fonts must not be empty")
  assert(code-fonts.len() >= 1, message: "typography.code-fonts must not be empty")
  _assert-length("typography.body-size", body-size)
  _assert-length("typography.slide-title-size", slide-title-size)
  _assert-length("typography.deck-title-size", deck-title-size)
  (
    body-fonts: body-fonts,
    code-fonts: code-fonts,
    body-size: body-size,
    slide-title-size: slide-title-size,
    deck-title-size: deck-title-size,
  )
}

// Slots accept content, not paths. This keeps consumer-owned assets outside the
// public package and lets Typst resolve images relative to the consuming deck.
#let brand(
  title-background: none,
  section-background: none,
  content-background: none,
  title-fill: none,
  section-fill: none,
  content-fill: none,
  title-foreground: none,
  section-foreground: none,
  title-mark: none,
  header-mark: none,
  header-reserve: 0cm,
  footer-left: none,
) = {
  assert(type(header-reserve) == length and header-reserve >= 0pt, message: "brand.header-reserve must be a non-negative length")
  (
    title-background: title-background,
    section-background: section-background,
    content-background: content-background,
    title-fill: title-fill,
    section-fill: section-fill,
    content-fill: content-fill,
    title-foreground: title-foreground,
    section-foreground: section-foreground,
    title-mark: title-mark,
    header-mark: header-mark,
    header-reserve: header-reserve,
    footer-left: footer-left,
  )
}

#let metadata(
  title: [Technical Brief],
  subtitle: [],
  author: [],
  institution: [],
  date: datetime.today(),
) = (title: title, subtitle: subtitle, author: author, institution: institution, date: date)

#let default-metadata = metadata()

#let theme-config(
  canvas: canvas(),
  palette: palette(),
  typography: typography(),
  brand: brand(),
  background: (kind: "none", mode: "off"),
  control-shape: auto,
  card-shape: auto,
  takeaway-position: "footer",
) = {
  assert(type(canvas) == dictionary, message: "theme-config.canvas must come from canvas()")
  assert(type(palette) == dictionary, message: "theme-config.palette must come from palette()")
  assert(type(typography) == dictionary, message: "theme-config.typography must come from typography()")
  assert(type(brand) == dictionary, message: "theme-config.brand must come from brand()")
  assert(type(background) == dictionary, message: "theme-config.background must be a background provider")
  let shape = if control-shape == auto { card-shape } else { control-shape }
  assert(shape in (auto, "rounded", "trapezoid"), message: "control-shape must be auto, rounded, or trapezoid")
  assert(takeaway-position in ("footer", "inline"), message: "takeaway-position must be footer or inline")
  (canvas: canvas, palette: palette, typography: typography, brand: brand, background: background, control-shape: shape, takeaway-position: takeaway-position)
}

#let default-config = theme-config()

// Inspired palettes and surfaces, not vendor templates or brand assets.
#let color-scheme(name) = {
  let schemes = (
    material: (navy: "30284A", paper: "FFFBFE", ink: "211F26", muted: "625B71", border: "CAC4D0", pale: "F0EBF5",
      accents: ("6750A4", "625B71", "306367", "724F68")),
    apple: (navy: "1D1D1F", paper: "F5F5F7", ink: "1D1D1F", muted: "626268", border: "D2D2D7", pale: "EEEEF2",
      accents: ("005CBE", "475569", "21696B", "684E88")),
    pvisor: (navy: "172071", paper: "FFFFFF", ink: "44484F", muted: "586A87", border: "E2E5EA", pale: "F1F3F7",
      accents: ("0339A6", "586A87", "005086", "4B527B")),
  )
  assert(name in schemes, message: "unknown color scheme: " + name)
  let s = schemes.at(name)
  palette(navy: rgb(s.navy), paper: rgb(s.paper), ink: rgb(s.ink), muted: rgb(s.muted),
    border: rgb(s.border), pale: rgb(s.pale), accents: s.accents.map(c => rgb(c)),
    danger: if name == "pvisor" { rgb("#A23E25") } else { rgb("#A52D28") },
    outcome: if name == "pvisor" { rgb("#AC2C22") } else { auto })
}

#let component-style(name) = {
  let shapes = (material: (radius: 11pt, heading: 18pt), apple: (radius: 7pt, heading: 19pt), pvisor: (radius: 0pt, heading: 18pt))
  assert(name in shapes, message: "unknown component style: " + name)
  shapes.at(name) + (name: name,)
}

#let with-appearance(config, colors: auto, style: auto) = {
  if colors != auto { config.palette = if type(colors) == str { color-scheme(colors) } else { colors } }
  if style != auto {
    config.appearance = component-style(style)
    config.typography.slide-title-size = config.appearance.heading
  }
  config
}

#let preset(name: "material", ..args, colors: auto, style: auto, canvas: canvas(), brand: brand(), background: default-config.background, control-shape: auto, card-shape: auto, takeaway-position: "footer") = {
  assert(args.pos().len() <= 1 and args.named().len() == 0, message: "preset accepts one base name")
  let base = args.pos().at(0, default: name)
  with-appearance(theme-config(canvas: canvas, brand: brand, background: background, control-shape: control-shape, card-shape: card-shape, takeaway-position: takeaway-position),
    colors: if colors == auto { base } else { colors }, style: if style == auto { base } else { style })
}
