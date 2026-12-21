# Hints

## General

- [Interacting with Lean][interacting] in the Lean reference describes every command of this concept.
- A mistake is easiest to see on the smallest value that shows it.
- Once a function is repaired, a `#guard` for each example keeps it that way while you work on the next one.

## 1. Weigh the train

- Evaluate the function on the shortest trains you can think of, and compare each answer with the one you expect.

## 2. Number the carts

- The mistake is in the helper, and a trace there shows the number that each cart gets.
- A trace is not a part of the solution: take it out again.

## 3. Find the tail lamp

- The wrong answer comes with a message, and the message says what went wrong.
- The introduction says which value a panic leaves behind.

## 4. Set the signal

- `#check` shows the order in which a function expects its arguments.

[interacting]: https://lean-lang.org/doc/reference/latest/Interacting-with-Lean/
