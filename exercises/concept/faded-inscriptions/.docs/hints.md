# Hints

## General

- [Functors][functors] in the Lean reference describes the `Functor` class.
- [Functors][fpil] in *Functional Programming in Lean* explains the class and its two rules.

## 1. Map over a shelf

- The result may hold items of another type than the shelf it comes from, which is why an update with `with` does not always work here.

## 2. Map over a reading

- The doubt is not a value of type `α`, so the function cannot be applied to it.

## 3. Make a fair copy

- The function knows nothing about `f` except that it is a functor, so `<$>` is the only way to reach the texts.

## 4. Mark the items

- The function that is mapped may use the shelf itself.

## 5. Count the runes

- The texts are two functors deep: in a reading, which is in a shelf.

[functors]: https://lean-lang.org/doc/reference/latest/Functors___-Monads-and--do--Notation/#Functor___mk
[fpil]: https://lean-lang.org/functional_programming_in_lean/Functors___-Applicative-Functors___-and-Monads/
