# Hints

## General

- [Definitions][definitions] in the Lean reference covers `let` and `where`.
- [Local Definitions][fpil] in *Functional Programming in Lean* shows `let` inside a definition.

## 1. Buy enough crates

- [`Nat` division][nat] rounds down, so a crate that is only partly needed gets lost.
  Decide what to change before you divide, not after.

## 2. Count the spare rations

- The result of a function call can be named with `let`, like any other value.

## 3. Calculate the cost

- A helper defined after `where` can take parameters, like a top-level function.

## 4. Share the cost

- This needs the same kind of rounding as task 1.

[definitions]: https://lean-lang.org/doc/reference/latest/Definitions/Definitions/
[fpil]: https://lean-lang.org/functional_programming_in_lean/Getting-to-Know-Lean/Additional-Conveniences/#local-definitions
[nat]: https://lean-lang.org/doc/reference/latest/Basic-Types/Natural-Numbers/
