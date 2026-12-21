# Hints

## General

- [Functors, Monads and `do`-Notation][reference] in the Lean reference describes the `Alternative` class.
- [Alternatives][fpil] in *Functional Programming in Lean* shows `<|>`, `failure` and `guard` at work.

## 1. Read a tally

- A `guard` is a step of a `do` block, and the steps after it only run when its condition holds.

## 2. Read a waymark

- The list gives a pair when it knows the name, and only the number of that pair is wanted.

## 3. Teach the wayfinder

- The second argument of `orElse` is a function that takes `()`, and not a `Way`: the introduction shows how to get at the way.

## 4. Find a way down

- The advice is built from the name of the way that was found, whichever way that is.
- `<$>` binds tighter than `<|>`: without parentheses, a function is mapped over the first try only.

## 5. Try everything

- An empty list has no try to return, and the class has a value for exactly that.

[reference]: https://lean-lang.org/doc/reference/latest/Functors___-Monads-and--do--Notation/
[fpil]: https://lean-lang.org/functional_programming_in_lean/Functors___-Applicative-Functors___-and-Monads/Alternatives/
