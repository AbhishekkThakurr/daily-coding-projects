"use strict";

/**
 * Trie (Prefix Tree)
 * Stores words character by character so prefix searches are fast:
 * insert / search / startsWith all run in O(word length).
 */

class TrieNode {
  constructor() {
    this.children = new Map(); // character -> TrieNode
    this.isEndOfWord = false;
  }
}

class Trie {
  #root = new TrieNode();
  #size = 0;

  insert(word) {
    const w = Trie.#normalise(word);
    let node = this.#root;
    for (const ch of w) {
      if (!node.children.has(ch)) node.children.set(ch, new TrieNode());
      node = node.children.get(ch);
    }
    if (!node.isEndOfWord) {
      node.isEndOfWord = true;
      this.#size += 1;
    }
  }

  search(word) {
    const node = this.#walk(Trie.#normalise(word));
    return node !== null && node.isEndOfWord;
  }

  startsWith(prefix) {
    return this.#walk(Trie.#normalise(prefix)) !== null;
  }

  /** All stored words beginning with `prefix`, in alphabetical order. */
  wordsWithPrefix(prefix) {
    const p = Trie.#normalise(prefix);
    const start = this.#walk(p);
    if (start === null) return [];
    const results = [];
    const dfs = (node, built) => {
      if (node.isEndOfWord) results.push(built);
      for (const ch of [...node.children.keys()].sort()) {
        dfs(node.children.get(ch), built + ch);
      }
    };
    dfs(start, p);
    return results;
  }

  get size() {
    return this.#size;
  }

  #walk(text) {
    let node = this.#root;
    for (const ch of text) {
      node = node.children.get(ch);
      if (node === undefined) return null;
    }
    return node;
  }

  static #normalise(word) {
    if (typeof word !== "string" || word.trim() === "") {
      throw new TypeError("word must be a non-empty string");
    }
    return word.trim().toLowerCase();
  }
}

function main(argv) {
  const trie = new Trie();
  const dictionary = [
    "apple", "app", "application", "apply", "banana", "band",
    "bandana", "cat", "cater", "dog",
  ];
  for (const word of dictionary) trie.insert(word);

  console.log(`Inserted ${trie.size} words: ${dictionary.join(", ")}`);

  const queries = argv.length > 0 ? argv : ["app", "appl", "ban", "xyz"];
  for (const q of queries) {
    console.log(
      `"${q}" -> exact word: ${trie.search(q)}, prefix matches: ` +
        (trie.wordsWithPrefix(q).join(", ") || "(none)")
    );
  }
}

if (require.main === module) {
  main(process.argv.slice(2));
}

module.exports = { Trie };
