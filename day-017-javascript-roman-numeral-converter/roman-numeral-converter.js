// Roman Numeral Converter
// Converts between integers (1 to 3999) and Roman numerals in both
// directions, and checks that a round trip gives back the original value.
//
// Usage:
//   node roman-numeral-converter.js 1994       (integer -> Roman)
//   node roman-numeral-converter.js MCMXCIV    (Roman -> integer)
//   node roman-numeral-converter.js            (runs built-in examples)

const TABLE = [
    [1000, "M"],
    [900, "CM"],
    [500, "D"],
    [400, "CD"],
    [100, "C"],
    [90, "XC"],
    [50, "L"],
    [40, "XL"],
    [10, "X"],
    [9, "IX"],
    [5, "V"],
    [4, "IV"],
    [1, "I"],
];

const VALUES = { I: 1, V: 5, X: 10, L: 50, C: 100, D: 500, M: 1000 };

// A valid Roman numeral (1-3999) follows this pattern: up to three M's,
// then hundreds, tens and ones, each using the subtractive forms.
const VALID_ROMAN = /^M{0,3}(CM|CD|D?C{0,3})(XC|XL|L?X{0,3})(IX|IV|V?I{0,3})$/;

function toRoman(num) {
    if (!Number.isInteger(num) || num < 1 || num > 3999) {
        throw new Error("Please give an integer between 1 and 3999.");
    }
    let remaining = num;
    let result = "";
    // Greedy approach: always take the largest symbol that fits.
    for (const [value, symbol] of TABLE) {
        while (remaining >= value) {
            result += symbol;
            remaining -= value;
        }
    }
    return result;
}

function fromRoman(text) {
    const roman = text.toUpperCase();
    if (roman === "" || !VALID_ROMAN.test(roman)) {
        throw new Error(`"${text}" is not a valid Roman numeral (1 to 3999).`);
    }
    let total = 0;
    let previous = 0;
    // Walk right to left: if a symbol is smaller than the one after it,
    // it is subtracted (like the I in IV = 4), otherwise added.
    for (let i = roman.length - 1; i >= 0; i--) {
        const value = VALUES[roman[i]];
        if (value < previous) {
            total -= value;
        } else {
            total += value;
            previous = value;
        }
    }
    return total;
}

function report(input) {
    if (/^[0-9]+$/.test(input)) {
        const num = Number(input);
        const roman = toRoman(num);
        const back = fromRoman(roman);
        console.log(`${num} -> ${roman}  (round trip check: ${roman} -> ${back})`);
    } else {
        const num = fromRoman(input);
        console.log(`${input.toUpperCase()} -> ${num}  (round trip check: ${num} -> ${toRoman(num)})`);
    }
}

const args = process.argv.slice(2);

try {
    if (args.length === 0) {
        // No arguments: run built-in examples in both directions.
        ["1", "4", "9", "58", "1994", "2026", "3999"].forEach(report);
        console.log();
        ["XIV", "XLII", "MCMXCIV", "MMXXVI"].forEach(report);
    } else if (args.length === 1) {
        report(args[0]);
    } else {
        console.error("Give exactly one value, e.g. node roman-numeral-converter.js 1994");
        process.exit(1);
    }
} catch (error) {
    console.error(error.message);
    process.exit(1);
}
