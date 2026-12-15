# Testimonial Cards (HTML/CSS)

A testimonial section with three student review cards. Each card has a
star rating, a quote, and a person row with an initials avatar, name
and role. Pure HTML and CSS — no JavaScript and no images; the big
quote mark and the avatars are drawn entirely with CSS.

## Concepts

- CSS Grid with `repeat(auto-fit, minmax(260px, 1fr))` so the cards
  reflow from three columns down to one without extra breakpoints
- `::before` generated content for the decorative quote mark,
  positioned absolutely inside a `position: relative` card
- Initials avatars: coloured `border-radius: 50%` circles with
  `linear-gradient` backgrounds, centred with Flexbox
- Flexbox for the avatar + name/role row
- `:hover` lift with `transform: translateY()` and a deeper
  `box-shadow`, smoothed by `transition`
- Semantic HTML: `section`, `article` and `blockquote`, with
  `aria-label` on the star ratings
- Responsive `@media` query: tighter padding and smaller heading on
  narrow screens

## How to run

Open `index.html` in any browser. No build step or server needed.

## Sample

The page shows the heading "What our students say" above three white
cards on a soft indigo-to-pink gradient. Each card shows gold stars
(two 5-star, one 4-star), a short quote, and a gradient initials
avatar with the student's name and year. Hovering a card lifts it
slightly with a deeper shadow; on a narrow screen the cards stack in
a single column.
