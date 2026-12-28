/*
 * Run-Length Encoding (RLE) in C
 *
 * Compresses a string by replacing each run of the same character with
 * the character followed by its count: "aaabbbcc" -> "a3b3c2".
 * A run of length 1 is written without a count: "abc" -> "abc".
 * The program then decodes the compressed form back and checks that the
 * round trip reproduces the original string exactly.
 *
 * Usage:
 *   ./run_length_encoding            (uses a built-in demo string)
 *   ./run_length_encoding aaabbbcc   (encodes the given argument)
 *
 * Note: digits in the input are rejected, because a digit in the encoded
 * form would be ambiguous with a run count.
 */

#include <ctype.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

#define MAX_LEN 1024

/* Encode src into dst. Returns 1 on success, 0 if src contains a digit. */
static int encode(const char *src, char *dst, size_t dst_size)
{
    size_t out = 0;
    size_t i = 0;
    size_t len = strlen(src);

    while (i < len) {
        char ch = src[i];
        size_t count = 1;

        if (isdigit((unsigned char)ch)) {
            return 0;
        }
        while (i + count < len && src[i + count] == ch) {
            count++;
        }

        if (count == 1) {
            if (out + 1 >= dst_size) return 0;
            dst[out++] = ch;
        } else {
            int written = snprintf(dst + out, dst_size - out, "%c%zu", ch, count);
            if (written < 0 || (size_t)written >= dst_size - out) return 0;
            out += (size_t)written;
        }
        i += count;
    }
    dst[out] = '\0';
    return 1;
}

/* Decode an RLE string back into dst. Returns 1 on success. */
static int decode(const char *src, char *dst, size_t dst_size)
{
    size_t out = 0;
    size_t i = 0;
    size_t len = strlen(src);

    while (i < len) {
        char ch = src[i++];
        long count = 1;

        if (i < len && isdigit((unsigned char)src[i])) {
            char *end;
            count = strtol(src + i, &end, 10);
            i = (size_t)(end - src);
        }
        if (count <= 0 || out + (size_t)count >= dst_size) return 0;
        memset(dst + out, ch, (size_t)count);
        out += (size_t)count;
    }
    dst[out] = '\0';
    return 1;
}

int main(int argc, char *argv[])
{
    const char *input = (argc > 1) ? argv[1] : "aaabbbbbbccdddddddde";
    char encoded[MAX_LEN];
    char decoded[MAX_LEN];

    if (strlen(input) == 0 || strlen(input) >= MAX_LEN) {
        fprintf(stderr, "Input must be 1-%d characters long.\n", MAX_LEN - 1);
        return 1;
    }
    if (!encode(input, encoded, sizeof encoded)) {
        fprintf(stderr, "Cannot encode \"%s\": digits are not allowed in the input.\n", input);
        return 1;
    }
    if (!decode(encoded, decoded, sizeof decoded)) {
        fprintf(stderr, "Decoding failed: output too large.\n");
        return 1;
    }

    printf("Original : %s (%zu chars)\n", input, strlen(input));
    printf("Encoded  : %s (%zu chars)\n", encoded, strlen(encoded));
    printf("Decoded  : %s\n", decoded);
    printf("Round trip: %s\n",
           strcmp(input, decoded) == 0 ? "OK - matches the original"
                                       : "MISMATCH!");

    if (strlen(encoded) < strlen(input)) {
        double saved = 100.0 * (1.0 - (double)strlen(encoded) / (double)strlen(input));
        printf("Saved %.1f%% of the space.\n", saved);
    } else {
        printf("No space saved - RLE only helps when there are long runs.\n");
    }
    return 0;
}
