// Array Chunker — split an array into smaller groups of a fixed size.
// Usage:
//   node arrayChunker.js                 (uses the built-in demo list)
//   node arrayChunker.js 3 a b c d e f g (chunk size first, then the items)
//   node arrayChunker.js 2 1 2 3 4 5      (numbers are kept as numbers)

function chunkArray(array, size) {
    if (!Array.isArray(array)) {
        throw new TypeError("First argument must be an array.");
    }
    if (!Number.isInteger(size) || size <= 0) {
        throw new RangeError("Chunk size must be a positive whole number.");
    }

    const chunks = [];
    for (let i = 0; i < array.length; i += size) {
        chunks.push(array.slice(i, i + size));
    }
    return chunks;
}

function parseItem(value) {
    // Keep numbers as numbers so the demo output is easy to read.
    const asNumber = Number(value);
    return value !== "" && !Number.isNaN(asNumber) ? asNumber : value;
}

function main() {
    const args = process.argv.slice(2);

    let size = 3;
    let items = ["apple", "banana", "cherry", "date", "elderberry", "fig", "grape"];

    if (args.length > 0) {
        size = Number(args[0]);
        items = args.slice(1).map(parseItem);
        if (items.length === 0) {
            console.log("No items given — nothing to chunk.");
            return;
        }
    }

    try {
        const chunks = chunkArray(items, size);
        console.log(`Original (${items.length} items): [${items.join(", ")}]`);
        console.log(`Chunk size: ${size}`);
        console.log(`Chunks (${chunks.length}):`);
        chunks.forEach((chunk, index) => {
            console.log(`  [${index + 1}] [${chunk.join(", ")}]`);
        });
    } catch (error) {
        console.error(`Error: ${error.message}`);
        process.exit(1);
    }
}

main();
