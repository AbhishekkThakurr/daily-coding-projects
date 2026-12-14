# Event Emitter (JavaScript)

A tiny publish/subscribe (pub/sub) system built from scratch — the same idea behind Node.js `EventEmitter` and browser `addEventListener`. Register listeners for an event, fire the event, and every listener runs.

## What it does

- `on(event, listener)` — register a listener (returns `this`, so calls can chain).
- `once(event, listener)` — register a listener that runs only the first time, then removes itself.
- `off(event, listener)` — remove a previously registered listener.
- `emit(event, ...args)` — call every listener for the event with the given arguments; returns `false` if nobody was listening.
- `listenerCount(event)` — how many listeners an event currently has.

The demo wires up a `"login"` event with a welcome message, an audit log, and a one-time first-login bonus, then shows `once()` and `off()` changing the listener list.

## Concepts

- Classes and methods
- `Map` of event names to `Set`s of listener functions (a `Set` also stops the same function being registered twice)
- Rest/spread arguments (`...args`) to forward any payload
- Closures — the `once()` wrapper remembers the real listener and unregisters itself
- Copying the listener set before iterating, because a `once()` listener mutates it mid-`emit()`
- Input validation with `TypeError`

## How to run

```bash
node event-emitter.js
```

## Sample run

```text
Listeners for "login": 3
Welcome, Thakur!
Audit log: Thakur logged in
First-login bonus unlocked for Thakur
Listeners for "login" after first emit: 2
Welcome, Thakur!
Audit log: Thakur logged in
Listeners for "login" after off(): 1
Audit log: Thakur logged in
Emitting unknown event returns: false
```
