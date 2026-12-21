# Kanban Board UI (HTML/CSS)

Day 39 of my daily coding projects.

A Trello-style Kanban board with three columns — To Do, In Progress and Done — task cards with colour-coded tags, and a hover lift effect. Pure HTML/CSS, no JavaScript.

## Concepts

- Flexbox row layout for the board columns (`display: flex`, `gap`, `overflow-x: auto` for horizontal scrolling)
- Fixed-width columns with `flex: 0 0 280px` so they never squash
- Card design with `box-shadow` and a `:hover` lift (`transform: translateY(-2px)` + `transition`)
- Colour-coded tag labels (Java / College / Fitness / Urgent)
- `linear-gradient` page background
- Responsive tweak with a `@media (max-width: 640px)` query

## How to run

Open `index.html` in any browser — no build step or server needed.

## Sample

Three columns on a blue gradient background: "To Do" (3 cards), "In Progress" (2 cards) and "Done" (2 cards). Hovering a card lifts it slightly with a deeper shadow; on a narrow screen the columns shrink and the board scrolls sideways.
