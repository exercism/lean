# Hints

## General

- [Recursive Definitions][recursion] in the Lean reference explains termination in detail.
- [Arrays and Termination][fpil] in *Functional Programming in Lean* shows how Lean checks that a recursive function stops.

## 1. Add the digits

- Lean uses the condition of an `if` as a fact when it checks the recursive call, but only for some ways of writing the condition: the introduction says which.

## 2. Write a number in binary

- The digit that is easiest to find is the rightmost one, and the list starts with the leftmost.

## 3. Find the greatest common divisor

- Lean cannot find a measure for this function by itself, and its error message says what it tried to prove.
- The `remainders` function in the introduction recurses in the same way.

## 4. Find the highest landing

- Lean only accepts a recursion that it can prove to end, and nobody has that proof for this stair: the last section of the introduction is about such functions.

[recursion]: https://lean-lang.org/doc/reference/latest/Definitions/Recursive-Definitions/
[fpil]: https://lean-lang.org/functional_programming_in_lean/Programming___-Proving___-and-Performance/Arrays-and-Termination/
