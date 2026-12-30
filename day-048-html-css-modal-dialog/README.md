# Day 48 — Modal Dialog UI (HTML/CSS)

A confirmation dialog built with HTML and CSS only — no JavaScript at
all. Clicking "Delete account…" opens the dialog; Cancel or Confirm
closes it.

## Concepts

- The `:target` pseudo-class: the overlay is shown only while the URL
  fragment matches its `id` (`#confirm-modal`), and the open/close links
  simply change that fragment
- `position: fixed` with `inset: 0` for a full-screen dimmed overlay
- `opacity` + `visibility` transitions for a fade in/out that still
  removes the overlay from interaction when hidden
- `transform: translateY() scale()` transition so the card slides and
  settles into place when opened
- Flexbox for centring the card and laying out the action buttons
- `role="dialog"` and `aria-modal` for accessibility, plus a media query
  that stacks the buttons on narrow screens

## How to run

Open `index.html` in any browser. No build step and no server needed.

## Sample

The page shows a dark gradient background with a heading, a short
explanation, and a pill-shaped "Delete account…" button. Clicking it
fades in a centred white card asking "Are you sure?" with Cancel and
"Yes, delete" actions; either button closes the dialog again.
