# Vertical Timeline (Day 27 — HTML/CSS)

A learning-journey timeline with alternating cards on either side of a centre line, built with pure HTML and CSS — no JavaScript and no images.

## Concepts

- The centre line is the container's `::before` pseudo-element, centred with `left: 50%` and `translateX(-50%)`, with a `linear-gradient` fill
- Alternating sides with `:nth-child(even)`: even events get `margin-left: 50%` and flip their padding and text alignment
- The dot on the line is each event's `::after` pseudo-element, positioned to sit exactly on the centre line
- Card hover lift with `transform: translateY(-4px)` and a deeper `box-shadow`, smoothed by `transition`
- Responsive collapse: below 640px the line moves to the left edge and every card stacks on one side via a media query

## How to run

Open `index.html` in any browser. No build step or server needed.

## Sample run

The page shows the heading "My Learning Timeline" with four cards — 2025 (Started BTech CSE), 2026 (Java and Web Basics), 2027 (DevOps Foundations) and 2028 (Cloud and CI/CD) — alternating left and right of a blue-to-purple centre line, each marked with a white dot ringed in the matching colour. On a narrow screen the cards stack in a single column beside a left-hand line.
