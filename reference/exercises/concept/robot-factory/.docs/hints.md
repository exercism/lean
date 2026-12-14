# Hints

## General

- The [Lifting Monads][lifting] section of the Lean reference explains how `get` and `throw` reach their layer.

## 1. Take a part

- `get` returns the stock, and `set` or `modify` changes it.
- `throw` fails with an error.

## 2. Build a robot

- A list of the parts of a model, and a `for` loop over it, keep the code short.
- `takePart` already fails at the first missing part.

## 3. Build all the orders

- Count the robots with `let mut` in a `do` block, or use `mapM` and `length`.
- `.run.run stock` runs the stack, and `Id.run` unwraps the result.

[lifting]: https://lean-lang.org/doc/reference/latest/Functors___-Monads-and--do--Notation/Lifting-Monads/
