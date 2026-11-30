# Responsive Navbar (HTML/CSS)

A sticky navigation bar that adapts to screen width using **pure HTML
and CSS, no JavaScript**. On wide screens the links sit in a row; on
small screens they hide behind a hamburger icon that opens the menu
when tapped.

## What it does

Shows a logo on the left and five links (Home, Projects, Notes, About,
Contact) on the right. Below 640px the links disappear and a
three-line hamburger appears instead; tapping it slides the links down
in a column. The toggle works with the CSS "checkbox hack" — a hidden
checkbox whose `:checked` state shows or hides the menu.

## Concepts

- Flexbox — `justify-content: space-between` puts the logo and links at opposite ends
- `position: sticky` — the navbar stays at the top while scrolling
- Checkbox hack — a hidden `<input type="checkbox">` plus a `<label>` replaces JavaScript toggling
- General sibling selector — `.menu-toggle:checked ~ .nav-links` shows the menu only when checked
- Media query (`@media max-width: 640px`) — switches to the hamburger layout on small screens
- `:hover` with `transition` — links brighten smoothly; the Contact button darkens

## How to run

Open `index.html` in any browser — no build step, no server needed.
Resize the window below 640px wide (or use device toolbar) to see the
hamburger menu.
