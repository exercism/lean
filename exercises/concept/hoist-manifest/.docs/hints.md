# Hints

## General

- [Applicative Functors][fpil] in *Functional Programming in Lean* builds a validation type much like `Checked`.
- [Functors, Monads and `do`-Notation][reference] in the Lean reference describes the `Applicative` class.

## 1. Share the cage

- A function of two arguments that is mapped over one option becomes a function inside an option.

## 2. Teach the tallyman

- The second argument of `seq` is a function that takes `()`, and not a `Checked` value: the introduction shows how to get at the value.
- A result may only pass when there is a function and a value to apply it to.

## 3. Check a manifest

- A constructor is a function, and can stand where a function is expected.
- The manifest is only built when all its parts have passed, and the instance of task 2 gathers the faults when they have not.

## 4. Check the crew

- A `map` with `checkManifest` gives a list of checked manifests, and not a checked list of manifests: the introduction shows a function that does.
- A function can take a triple apart in its parameter, as in `fun (a, b, c) => …`.

[fpil]: https://lean-lang.org/functional_programming_in_lean/Functors___-Applicative-Functors___-and-Monads/Applicative-Functors/
[reference]: https://lean-lang.org/doc/reference/latest/Functors___-Monads-and--do--Notation/
