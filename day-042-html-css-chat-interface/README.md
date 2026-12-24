# Day 42 — Chat Interface UI

## What it does

A static messaging-app screen built with pure HTML and CSS: a gradient
header with avatar and online status, a conversation with incoming and
outgoing message bubbles, an animated "typing..." indicator, and a rounded
message input bar with a Send button.

## Concepts

- Flexbox column layout for the chat card, header and message list
- `align-self: flex-start / flex-end` to push incoming bubbles left and
  outgoing bubbles right
- Asymmetric `border-radius` (one flat corner) for the classic chat-bubble
  tail look
- `::before` pseudo-element for the green online dot
- `@keyframes` bounce animation with staggered `animation-delay` on the
  three typing dots
- `:focus` ring on the input and `:hover` / `:active` states on the
  Send button
- Media query at 480px so bubbles widen on small screens

## How to run

Open `index.html` in any browser — no build step or server needed.

## Sample run

The page shows a "Study Partner" chat: a *Today* divider, two incoming
(white, left) and two outgoing (gradient, right) messages with timestamps,
three bouncing typing dots, and a pill-shaped input with a Send button.
Hovering a bubble lifts it slightly, and clicking the input shows a
purple focus ring.
