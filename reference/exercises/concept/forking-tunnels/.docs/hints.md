# Hints

## General

- [Inductive Types][inductive] in the Lean reference describes recursive types in detail.
- [Datatypes and Patterns][fpil] in *Functional Programming in Lean* shows recursive functions on recursive types.

## 1. Draw the cave

- Lean does not report a misspelled or misplaced type name in a signature as unknown: it quietly treats the name as a type parameter, and the errors then appear in other places.
  So the type has to be called exactly `Cave`, and stand above the functions that use it.

## 2. Count the chambers

- A function on a cave can call itself twice in the same case, once for each passage.

## 3. Measure the depth

- The longest way down goes through one of the two passages, and not through both.

## 5. Plan the route

- The order of the names is the order in which you put the parts of the answer together.

## 6. Refill the lamps

- A value cannot be changed: refilling means building a new cave of the same shape.

[inductive]: https://lean-lang.org/doc/reference/latest/The-Type-System/Inductive-Types/
[fpil]: https://lean-lang.org/functional_programming_in_lean/Getting-to-Know-Lean/Datatypes-and-Patterns/
