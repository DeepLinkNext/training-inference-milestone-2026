// Public entry point for the DeepLink Technical Brief theme.
// Import this file as a namespace: `#import "theme/lib.typ" as brief`.

#import "src/config.typ" as _cfg
#import "src/engine.typ" as _engine

// Configuration.
#let standard-canvas = _cfg.standard-canvas
#let wide-canvas = _cfg.wide-canvas
#let canvas = _cfg.canvas
#let palette = _cfg.palette
#let typography = _cfg.typography
#let brand = _cfg.brand
#let metadata = _cfg.metadata
#let color-scheme = _cfg.color-scheme
#let preset = _cfg.preset
#let theme-config = _cfg.theme-config
#let default-config = _cfg.default-config
#let default-metadata = _cfg.default-metadata

// Runtime and slide skeletons.
#let theme = _engine.theme
#let title-slide = _engine.public-title-slide
#let slide = _engine.public-content-slide

#let section(..args, title: auto, label: auto, summary: none, tags: none, body: none) = {
  let positional = args.pos()
  assert(positional.len() <= 1, message: "section accepts at most one positional title")
  let resolved-title = if positional.len() == 1 { positional.first() } else { title }
  assert(resolved-title != auto, message: "section requires a title")
  let details = [
    #if summary != none { summary }
    #if tags != none {
      if summary != none { v(0.20cm) }
      tags
    }
    #if body != none {
      if summary != none or tags != none { v(0.20cm) }
      body
    }
  ]
  _engine.public-section-slide(title: resolved-title, label: label, body: details)
}

// Compatibility for decks authored before the shorter public names.
#let content-slide = slide
#let section-slide = section

// Layout primitives.
#let render = _engine.render-layout
#let columns = _engine.cols
#let rows = _engine.rows
#let equal-columns = _engine.equal-cols
#let card-grid = _engine.card-grid
#let stack = _engine.vstack
#let vertical-center = _engine.vcenter

// Cards and compact information components.
#let card = _engine.public-card
#let kpi = _engine.kpi
#let kpi-row = _engine.kpi-row
#let callout = _engine.callout
#let image-card = _engine.image-card
#let data-table = _engine.data-table
#let info-panel = _engine.info-panel
#let intro = _engine.intro
#let badge-card = _engine.badge-card
#let evidence-card = _engine.evidence-card
#let formula-card = _engine.formula-card
#let loss-card = _engine.loss-card
#let loss-grid = _engine.loss-grid
#let phase-card = _engine.phase-card
#let banner = _engine.banner-strip
#let bullets = _engine.bullets
#let bullet-row = _engine.bullet-row
#let flow-arrow = _engine.flow-arrow
#let flow-node = _engine.flow-node
#let process-flow = _engine.process-flow
#let ribbon-list = _engine.ribbon-list
#let ribbon-row = _engine.ribbon-row
#let stage-item = _engine.stage-item
#let step-hint = _engine.step-hint
#let tint-cell = _engine.tint-cell
#let vertical-card = _engine.vcard
#let closing-banner = _engine.closing-banner

// Consumer-proven content controls.
#let flat-card = _engine.flat-card
#let rail-card = _engine.rail-card
#let label-band = _engine.label-band
#let note = _engine.public-note
#let source-note = _engine.source-note
#let section-chip = _engine.section-chip
#let flow-card = _engine.flow-card
#let chip = _engine.chip
#let color-swatch = _engine.color-swatch
#let legend-item = _engine.legend-item
#let comparison-row = _engine.comparison-row
#let comparison-list = _engine.comparison-list
#let spec-row = _engine.spec-row
#let media-card = _engine.media-card
#let layer = _engine.layer
#let layer-stack = _engine.layer-stack
#let ladder-step = _engine.ladder-step
#let ladder = _engine.ladder
#let reference-card = _engine.reference-card

// Argument builders and explanatory structures.
#let contrast = _engine.contrast-pair
#let milestone = _engine.milestone
#let timeline = _engine.timeline
#let claim = _engine.claim-block
#let facet = _engine.facet
#let framework = _engine.framework-triad
#let notice = _engine.admonition
#let quadrant = _engine.quadrant
#let matrix-row = _engine.mrow
#let compare-matrix = _engine.compare-matrix
#let matrix-legend = _engine.matrix-legend
#let chain-step = _engine.cstep
#let causal-chain = _engine.causal-chain
#let phase = _engine.phase
#let phase-track = _engine.phase-track
#let tradeoff = _engine.tradeoff-ledger
#let pyramid = _engine.pyramid-claim
#let rating = _engine.mlevel
#let rating-list = _engine.rating-list

// Semantic colors are data, so a brand can choose them explicitly without
// importing implementation tokens from src/engine.typ.
#let colors = (
  navy: _engine.navy,
  blue: _engine.blue,
  blue-soft: _engine.blue2,
  gold: _engine.gold,
  teal: _engine.teal,
  paper: _engine.paper,
  ink: _engine.ink,
  muted: _engine.muted-color,
  border: _engine.border,
  pale: _engine.pale,
  light: _engine.light,
  row-alt: _engine.rowalt,
  info: _engine.info-color,
  success: _engine.ok-color,
  warning: _engine.warn-color,
  danger: _engine.danger-color,
  violet: _engine.violet-color,
  cyan: _engine.cyan-color,
  orange: _engine.orange-color,
  slate: _engine.slate-color,
  ghost: _engine.ghost-color,
)

#let tokens = (
  card-radius: _engine.card-radius,
  chip-radius: _engine.chip-radius,
  card-stroke: _engine.card-stroke,
  card-accent-stroke: _engine.card-accent-stroke,
  card-inset: _engine.card-inset,
  card-title-size: _engine.fs-card-title,
  card-body-size: _engine.fs-card-body,
  card-note-size: _engine.fs-card-note,
  tag-size: _engine.fs-tag,
  layout-gap: _engine.layout-gap,
  inline-gap: 3pt,
  related-gap: _engine.related-gap,
  group-gap: _engine.group-gap,
)

// Layout roles for authored slide content.
#let group(..items) = stack(..items, gap: tokens.related-gap)
#let divider() = context line(length: 100%, stroke: 0.5pt + _engine.public-theme-config.get().palette.border)
#let figure-area(body, height: auto) = context _engine.shape-surface(block,
  width: 100%, height: height, inset: tokens.group-gap,
  fill: _engine.public-theme-config.get().palette.pale, body,
)

#let point(title, body) = (title: title, body: body)
#let points(..points) = group(..points.pos().enumerate().map(pair => {
  let (i, point) = pair
  stage-item(str(i + 1), point.title, point.body)
}))

#let topic-nav(labels, current: none) = context {
  assert(current in labels, message: "topic-nav: current must be one of the labels")
  let palette = _engine.public-theme-config.get().palette
  for (i, label) in labels.enumerate() {
    if i > 0 { h(tokens.inline-gap) }
    let selected = label == current
    chip(label, accent: if selected { palette.accents.first() } else { palette.muted }, prominent: selected)
  }
}

#let key-term(body) = context text(fill: _engine.public-theme-config.get().palette.accents.first(), weight: "bold", body)

#let formula-row(label, formula, detail) = context {
  let palette = _engine.public-theme-config.get().palette
  _engine.shape-surface(block, width: 100%, inset: tokens.related-gap, stroke: 0.5pt + palette.border,
    grid(columns: (1fr, 1.5fr, 3fr), align: left + horizon,
      _engine.shape-title(label, palette.accents.first()), formula, detail))
}

// Lane labels identify alternatives; arrows show sequence only within each lane.
#let branch(label, ..steps) = (label: label, steps: steps.pos())
#let branch-flow(..branches, start: none, stages: ()) = context {
  let lanes = branches.pos()
  assert(lanes.len() > 0 and stages.len() > 0, message: "branch-flow needs at least one stage and branch")
  assert(lanes.all(lane => lane.steps.len() == stages.len()), message: "each branch needs one step per stage")
  let p = _engine.public-theme-config.get().palette
  let tracks = (0.7fr,) + stages.enumerate().map(((i, _)) => if i == 0 { (1fr,) } else { (auto, 1fr) }).flatten()
  let header = (note[分支],) + stages.enumerate().map(((i, name)) => if i == 0 { (key-term(name),) } else { ([], key-term(name)) }).flatten()
  let cells = lanes.map(lane => (chip(lane.label, accent: p.roles.primary),) + lane.steps.enumerate().map(((i, step)) => {
    let cell = _engine.shape-surface(block, width: 100%, fill: p.pale, inset: tokens.related-gap, step)
    if i == 0 { (cell,) } else { (flow-arrow([], accent: p.roles.primary), cell) }
  }).flatten()).flatten()
  group(..(if start == none { () } else { (label-band([共同起点], start, accent: p.roles.primary),) }),
    grid(columns: tracks, gutter: tokens.inline-gap, align: left + horizon, ..header, ..cells))
}

// Enter each option once, then align its descriptions by shared criteria.
#let option(title, ..details) = (title: title, details: details.pos())
#let compare-options(..options, criteria: ()) = {
  let items = options.pos()
  assert(items.len() >= 2 and criteria.len() > 0, message: "compare-options needs at least two options and one criterion")
  assert(items.all(item => item.details.len() == criteria.len()), message: "each option needs one detail per criterion")
  let rows = (([比较维度], ..items.map(item => item.title)),) + criteria.enumerate().map(((i, criterion)) =>
    (criterion, ..items.map(item => item.details.at(i))))
  data-table(rows, columns: (0.7fr,) + items.map(_ => 1fr), highlight-last: false)
}

// Milestone reporting. Only show optional columns that the author supplied.
#let check-item(name, actual: none, target: none, previous: none, method: none, status: none, evidence: none) = (
  name: name, target: target, previous: previous, method: method, actual: actual, status: status, evidence: evidence,
)
#let check-table(..items) = {
  let items = items.pos()
  assert(items.len() > 0, message: "check-table needs at least one check-item")
  assert(items.all(item => item.actual != none), message: "each check-item needs actual:")
  let fields = (("name", [指标]), ("target", [目标]), ("previous", [上期]), ("method", [考核方式]),
    ("actual", [本期实际]), ("status", [状态]), ("evidence", [佐证]))
  let visible = fields.filter(f => items.any(item => item.at(f.first()) != none))
  let rows = (visible.map(f => f.last()),) + items.map(item => visible.map(f => {
    let cell = item.at(f.first())
    if cell == none { [—] } else { cell }
  }))
  data-table(rows, columns: visible.map(f => if f.first() == "actual" { 2fr } else { 1fr }), highlight-last: false)
}

#let progress-summary(problem: none, method: none, result: none) = group(
  label-band([难点], problem), label-band([方法], method), label-band([结果], result),
)

#let evidence-pair(claim: none, evidence: none, caveat: none) = stack(
  columns((1fr, 1fr), group(key-term[成果主张], claim), group(key-term[佐证材料], evidence)),
  ..(if caveat == none { () } else { (notice("核验边界", caveat),) }),
)

#let _support-band(label, body, color, fill, outline: false, height: 28pt) = {
    let palette = _engine.public-theme-config.get().palette
    let caption = text(fill: white, size: 1.18em, weight: "bold", label)
    let slope = if outline { 9pt } else { 11pt }
    let width = measure(caption).width + 16pt + slope
    let top-edge = if outline { width - slope } else { width }
    let bottom-edge = if outline { width } else { width - slope }
    let rounded = _engine.public-theme-config.get().at("control-shape", default: auto) == "rounded"
    block(width: 100%, height: height, fill: fill, radius: if rounded { tokens.card-radius } else { 0pt }, clip: rounded,
      stroke: if outline { 0.8pt + color },
      grid(columns: (width, 1fr), align: horizon,
        block(width: width, height: height)[
          #if not outline and not rounded {
            place(top + left, polygon(fill: color.lighten(46%), stroke: none,
              (0pt, 0pt), (width - 1.3 * slope, 0pt), (width - 0.12 * slope, height), (0pt, height)))
          }
          #place(top + left, polygon(fill: color, stroke: none,
            (0pt, 0pt), (if rounded { width } else { top-edge }, 0pt),
            (if rounded { width } else { bottom-edge }, height), (0pt, height)))
          #align(left + horizon)[#h(8pt)#caption]
        ],
        block(inset: (x: 6pt), text(fill: palette.ink, size: 1.18em, weight: "bold", body)),
      ))
  }

#let support-box(label, body, height: 30pt) = context {
  let blue = _engine.public-theme-config.get().palette.accents.first().darken(42%)
  _support-band(label, body, blue, white, outline: true, height: height)
}
#let support-arrow(label, angle: 0deg) = context {
  let blue = _engine.public-theme-config.get().palette.accents.first().darken(42%)
  align(center + horizon, box(grid(columns: (auto, auto), column-gutter: tokens.inline-gap, align: horizon, rotate(angle, box(width: 16pt, height: 10pt,
    polygon(fill: gradient.linear(blue.lighten(30%), white, angle: 90deg), stroke: none,
      (8pt, 0pt), (16pt, 6pt), (12pt, 6pt), (15pt, 10pt), (1pt, 10pt), (4pt, 6pt), (0pt, 6pt)))), text(weight: "bold", label))))
}
#let _ribbon-color(palette) = palette.roles.outcome
#let ribbon-band(label, body, compact: false) = context {
  let red = _ribbon-color(_engine.public-theme-config.get().palette)
  _support-band(label, body, red, red.lighten(92%), height: if compact { 23pt } else { 28pt })
}
#let goal-box(body) = context {
  let palette = _engine.public-theme-config.get().palette
  align(center, _engine.shape-surface(block, width: 80%, fill: white,
    stroke: (paint: _ribbon-color(palette), dash: "dashed", thickness: 0.85pt),
    radius: 16pt, inset: (x: tokens.group-gap, y: 7pt),
    align(center, text(size: 1.65em, weight: "bold", fill: palette.ink, body))))
}
// Earlier names remain valid in existing decks.
#let parallel-points = points
#let chip-nav = topic-nav

#let palettes = (
  semantic: _engine.semantic-accent-palette,
  google: _engine.google-accent-palette,
  material: _engine.material-accent-palette,
  classic-mac: _engine.classic-mac-accent-palette,
)

#let brand-rule = _engine.brand-rule
#let ending-strip = _engine.ending-strip
