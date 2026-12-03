# Product Cards (HTML/CSS)

Three e-commerce product cards in a **responsive grid** — pure HTML
and CSS, no JavaScript. Each card shows a product visual, name,
description, star rating, price (with a struck-through MRP where on
sale), and an Add to Cart button.

## What it does

Lays out Wireless Headphones, a Smart Watch, and a Laptop Backpack
side by side on wide screens, wrapping to a single column on phones.
Cards lift with a deeper shadow on hover, corner badges mark Sale and
New items, and each product visual sits on its own soft gradient panel.

## Concepts

- CSS Grid — `repeat(auto-fit, minmax(260px, 1fr))` fits as many columns as the width allows
- `position: absolute` badge inside a `position: relative` card
- Card hover lift — `transform: translateY(-6px)` with `transition` and a growing `box-shadow`
- `linear-gradient` panels for the product visuals (no image files needed)
- `<s>` for the struck-through original price; `aria-label` on the star rating for screen readers
- Media query (`@media max-width: 520px`) — tighter padding and heading on small screens

## How to run

Open `index.html` in any browser — no build step, no server needed.
`style.css` sits next to it and is linked from the page head.
Resize the window to see the grid reflow from three columns to one.
