# Weather Widget UI (HTML/CSS)

A glassmorphism weather card showing the current conditions for a city,
four detail tiles (humidity, wind, UV index, rain chance) and a five-day
forecast strip. Pure HTML and CSS — no JavaScript, no images; the sun is
drawn with a CSS radial gradient and layered `box-shadow` glow.

## Concepts

- Glassmorphism: translucent background, `backdrop-filter: blur()`,
  soft border and shadow over a page gradient
- CSS-drawn sun with `radial-gradient` and a glow from `box-shadow`
- Flexbox for the header and current-conditions row
- CSS Grid for the detail tiles (4 columns) and forecast (5 columns)
- `:hover` lift on forecast days with a `transition`
- Responsive `@media` query: smaller type, 2-column detail grid on
  narrow screens

## How to run

Open `index.html` in any browser. No build step or server needed.

## Sample

The card shows Panipat, Haryana at 24°C, sunny and clear (H: 26°, L: 11°),
with humidity 48%, wind 11 km/h, UV index 5 (moderate), 0% rain chance,
and a five-day forecast from Today (26°/11°) through Wednesday (24°/10°).
Hovering a forecast day lifts it with a lighter background.
