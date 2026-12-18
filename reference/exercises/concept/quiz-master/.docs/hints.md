# Hints

## General

- The [IO][io] chapter of the Lean reference covers printing and reading.
- [Hello, World!][fpil] in *Functional Programming in Lean* builds programs that print and read.

## 1. Ask a question

- String interpolation can build the line.

## 2. Read an answer

- `(← IO.getStdin).getLine` reads a line.
- `trimAscii` returns a slice: `.copy` turns it into a `String`.

## 3. Check an answer

- `String.toLower` converts a string to lower case.

## 4. Run the quiz

- A `for` loop over the questions, with a `let mut` score and a `let mut` question number, works well.
- Reuse the actions and the function from the previous tasks.

[io]: https://lean-lang.org/doc/reference/latest/IO/
[fpil]: https://lean-lang.org/functional_programming_in_lean/Hello___-World___/
