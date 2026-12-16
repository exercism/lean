# Hints

## General

- [Type Classes][classes] in the Lean reference describes classes and instances in detail.
- [Overloading and Type Classes][fpil] in *Functional Programming in Lean* builds a class and its instances step by step.

## 1. Account for a lantern

- Inside an instance, a method is defined under its short name, and outside the class it is called with the name of the class in front.

## 3. Add up the draw

- `[Relic α]` in the signature is what allows the function to call the methods on a value of type `α`.
- `#eval` cannot tell what an empty list holds, which is why the second example states the type.

## 5. Find the relic that draws the most

- Whether a tie goes to the first or to the last relic depends on the comparison you choose.

[classes]: https://lean-lang.org/doc/reference/latest/Type-Classes/
[fpil]: https://lean-lang.org/functional_programming_in_lean/Overloading-and-Type-Classes/
