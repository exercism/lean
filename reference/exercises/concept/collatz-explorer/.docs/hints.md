# Hints

## General

- [Recursive Definitions][recursion] in the Lean reference explains termination in detail.

## 1. Add the digits

- `n % 10` is the last digit of `n`, and `n / 10` is the rest.
- Lean can see on its own that `n / 10` is smaller than `n`, if you compare with `<` (or `=`), not `==`.

## 2. Write a number in binary

- `n % 2` is the last binary digit of `n`, and `n / 2` is the rest.
- `++ [d]` adds a digit at the end of a list.
- As in task 1, compare with `<` (or `=`), not `==`, so that Lean sees that `n / 2` is smaller than `n`.

## 3. Find the greatest common divisor

- Write the condition as `b = 0`, so that Lean can use it in a proof.
- Add `termination_by b`, and the same `decreasing_by` line as `remainders` in the introduction.

## 4. Count Collatz steps

- Since nobody can prove that the sequence reaches `1`, the function has to be `partial`.

[recursion]: https://lean-lang.org/doc/reference/latest/Definitions/Recursive-Definitions/
