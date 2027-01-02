# Skeleton Loading Screen

A pure HTML/CSS skeleton loader: grey placeholder blocks shaped like a social-media post card, with a shimmer highlight sweeping across them while real content loads.

## Concepts

- `@keyframes` shimmer — a `linear-gradient` with `background-size: 200%` and animated `background-position`
- Flexbox card header (circular avatar + name/time lines) and percentage-width text lines
- `aria-busy` / `aria-label` so screen readers know the content is still loading
- `prefers-reduced-motion` media query to stop the animation for users who ask for it
- Responsive media query shrinking the image block on small screens

## How to run

Open `index.html` in any browser. No JavaScript needed — the animation is CSS only.

## What you see

Two post-shaped cards made of grey blocks: a round avatar, two short lines for name and time, full-width lines for the post text, and a large rectangle where the image will appear. A light band sweeps left to right across every block, repeating every 1.4 seconds. Because the placeholders match the final layout's size, the page does not jump when the real content replaces them.
