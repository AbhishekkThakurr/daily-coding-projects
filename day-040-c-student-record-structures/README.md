# Student Record using Structures (C)

Day 40 of my daily coding projects.

Stores a small class list in an array of `struct Student` records, prints it as a table, then finds the topper (highest marks) and the class average in a single pass.

## Concepts

- `struct` — grouping related fields (`roll`, `name`, `marks`) into one type
- Array of structs, accessed with the dot operator (`students[i].marks`)
- `sizeof(sample) / sizeof(sample[0])` to count array elements
- `memcpy` to copy the built-in sample class
- Formatted table output with field widths (`%-6d`, `%-16s`)
- Input validation with `scanf` return value and marks range check

## How to run

```bash
gcc -Wall -Wextra -std=c11 -o student_record student_record.c
./student_record        # built-in sample class
./student_record 3      # read 3 students (roll name marks) from stdin
```

## Sample run

```
$ ./student_record
Roll   Name             Marks
------ ---------------- -----
101    Aarav            88.5
102    Priya            95.0
103    Rohan            72.5
104    Sneha            91.0
105    Karan            64.5

Topper: Priya (Roll 102) with 95.0 marks
Class average: 82.30
```
