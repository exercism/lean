# Hints

## General

- [Definitions][definitions] in the Lean reference covers `def` for both values and functions.
- [Functions and Definitions][fpil] in *Functional Programming in Lean* walks through `def` with examples.
- If you run Lean locally, you may try out an expression with `#eval` before you write it into a `def`.
  The online editor does not show `#eval` output.

## 1. Note the price of a map

- A constant is a `def` with a type and no parameters.

## 2. Calculate the takings

- A name can only be used below the line that defines it.

## 3. Calculate what the strongbox should hold

- A function call has no parentheses or commas around its arguments: `f x y`, not `f(x, y)`.
- A function call binds more tightly than any operator, so `f x + 1` means `(f x) + 1`, as [Evaluating Expressions][fpil-eval] explains.

[definitions]: https://lean-lang.org/doc/reference/latest/Definitions/
[fpil]: https://lean-lang.org/functional_programming_in_lean/Getting-to-Know-Lean/Functions-and-Definitions/
[fpil-eval]: https://lean-lang.org/functional_programming_in_lean/Getting-to-Know-Lean/Evaluating-Expressions/
