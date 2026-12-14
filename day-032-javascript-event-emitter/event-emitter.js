// Event Emitter
// A tiny publish/subscribe system: register listeners with on(),
// fire them with emit(), register one-time listeners with once(),
// and remove listeners with off().

class EventEmitter {
  constructor() {
    this.listeners = new Map(); // event name -> Set of listener functions
  }

  on(event, listener) {
    if (typeof listener !== "function") {
      throw new TypeError("Listener must be a function");
    }
    if (!this.listeners.has(event)) {
      this.listeners.set(event, new Set());
    }
    this.listeners.get(event).add(listener);
    return this; // allows chaining: emitter.on(...).on(...)
  }

  once(event, listener) {
    const wrapper = (...args) => {
      this.off(event, wrapper);
      listener(...args);
    };
    return this.on(event, wrapper);
  }

  off(event, listener) {
    const set = this.listeners.get(event);
    if (set) {
      set.delete(listener);
      if (set.size === 0) this.listeners.delete(event);
    }
    return this;
  }

  emit(event, ...args) {
    const set = this.listeners.get(event);
    if (!set || set.size === 0) return false;
    // Copy first: a once() listener removes itself while we iterate.
    for (const listener of [...set]) {
      listener(...args);
    }
    return true;
  }

  listenerCount(event) {
    const set = this.listeners.get(event);
    return set ? set.size : 0;
  }
}

// --- Demo ---
const bus = new EventEmitter();

function welcome(name) {
  console.log(`Welcome, ${name}!`);
}

bus.on("login", welcome);
bus.on("login", (name) => console.log(`Audit log: ${name} logged in`));
bus.once("login", (name) => console.log(`First-login bonus unlocked for ${name}`));

console.log(`Listeners for "login": ${bus.listenerCount("login")}`);
bus.emit("login", "Thakur");
console.log(`Listeners for "login" after first emit: ${bus.listenerCount("login")}`);
bus.emit("login", "Thakur");

bus.off("login", welcome);
console.log(`Listeners for "login" after off(): ${bus.listenerCount("login")}`);
bus.emit("login", "Thakur");

console.log(`Emitting unknown event returns: ${bus.emit("logout", "Thakur")}`);
