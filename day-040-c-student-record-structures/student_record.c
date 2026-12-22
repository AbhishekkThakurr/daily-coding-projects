/*
 * Student Record using Structures (C)
 * Day 40 of daily coding projects.
 *
 * Stores a small class list in an array of structs, prints it as a
 * table, then finds the topper (highest marks) and the class average.
 *
 * Usage:
 *   ./student_record            -> built-in sample class
 *   ./student_record 3          -> read 3 students from stdin
 *                                  (roll name marks, one per line)
 */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

#define MAX_STUDENTS 100
#define NAME_LEN 32

struct Student {
    int roll;
    char name[NAME_LEN];
    float marks;
};

static void print_table(const struct Student students[], int count)
{
    printf("%-6s %-16s %s\n", "Roll", "Name", "Marks");
    printf("------ ---------------- -----\n");
    for (int i = 0; i < count; i++) {
        printf("%-6d %-16s %.1f\n", students[i].roll,
               students[i].name, students[i].marks);
    }
}

int main(int argc, char *argv[])
{
    struct Student students[MAX_STUDENTS];
    int count;

    if (argc > 1) {
        count = atoi(argv[1]);
        if (count < 1 || count > MAX_STUDENTS) {
            fprintf(stderr, "Error: student count must be 1-%d.\n",
                    MAX_STUDENTS);
            return 1;
        }
        printf("Enter %d students (roll name marks):\n", count);
        for (int i = 0; i < count; i++) {
            if (scanf("%d %31s %f", &students[i].roll,
                      students[i].name, &students[i].marks) != 3) {
                fprintf(stderr, "Error: invalid input for student %d.\n",
                        i + 1);
                return 1;
            }
            if (students[i].marks < 0.0f || students[i].marks > 100.0f) {
                fprintf(stderr, "Error: marks must be between 0 and 100.\n");
                return 1;
            }
        }
    } else {
        struct Student sample[] = {
            {101, "Aarav", 88.5f},
            {102, "Priya", 95.0f},
            {103, "Rohan", 72.5f},
            {104, "Sneha", 91.0f},
            {105, "Karan", 64.5f},
        };
        count = (int)(sizeof(sample) / sizeof(sample[0]));
        memcpy(students, sample, sizeof(sample));
    }

    print_table(students, count);

    /* Single pass: track the topper and accumulate the total. */
    int topper = 0;
    double total = 0.0;
    for (int i = 0; i < count; i++) {
        total += students[i].marks;
        if (students[i].marks > students[topper].marks) {
            topper = i;
        }
    }

    printf("\nTopper: %s (Roll %d) with %.1f marks\n",
           students[topper].name, students[topper].roll,
           students[topper].marks);
    printf("Class average: %.2f\n", total / count);
    return 0;
}
