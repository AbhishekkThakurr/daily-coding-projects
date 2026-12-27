# Day 45 — Step Progress Tracker (HTML/CSS)

A parcel-delivery progress tracker: five steps joined by connector
lines, with completed steps ticked, the current step highlighted with
a ring, and upcoming steps greyed out. Pure HTML/CSS, no JavaScript.

## Concepts

- Flexbox row of equal-width steps (`flex: 1`)
- Connector lines drawn with the `::after` pseudo-element, positioned
  between circles and hidden on `:last-child`
- State classes — `.done`, `.current` — driving circle, line and
  label colours
- `box-shadow` ring on the current step, `:hover` scale on circles
- Media query that hides the date hints on narrow screens

## How to run

Open `index.html` in any browser:

```bash
xdg-open index.html   # Linux
open index.html       # macOS
```

## Sample

A white card on a soft gradient showing five steps — Ordered,
Packed, Shipped (indigo circles with ticks, indigo connector lines),
Out for delivery (numbered circle with an indigo ring), and Delivered
(grey) — each with a date hint below its label.
