# FAQ Accordion (Day 24 — HTML/CSS)

A frequently-asked-questions accordion built with plain HTML and CSS — no JavaScript at all. Each question expands and collapses using the browser's native `<details>` and `<summary>` elements.

## Concepts

- `<details>` / `<summary>`: native expand-collapse behaviour, keyboard accessible out of the box
- The `[open]` attribute selector styles the expanded state (border colour + shadow)
- `summary::after` draws a plus icon that rotates 45° into a cross when open, with a CSS `transition`
- `::-webkit-details-marker` hides the default disclosure triangle
- Flexbox for the question row (text left, icon right), `max-width` centred layout
- Media query at 480px for small screens

## How to run

Open `index.html` in any browser. Click a question (or Tab to it and press Enter/Space) to toggle its answer.

## Sample run

The page shows five question cards on a soft gradient background. Clicking "How does the plus icon rotate?" expands that card with a subtle shadow, rotates its plus icon into a cross, and reveals the answer text underneath. All five items toggle independently.
