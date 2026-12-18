# Hints

## General

- [Polymorphism][fpil] in *Functional Programming in Lean* explains type parameters and implicit arguments.
- [Function Types][functions] in the Lean reference describes implicit parameters in detail.

## 1. Store an item

- `++` needs a list on both sides, also when one of them holds a single item.

## 3. Change what is inside

- A structure can be copied with some of its fields changed, even when the change gives it another type.

## 4. Take an item out

- A lowercase Greek letter that Lean does not know becomes a type parameter when it appears in a signature, without being declared.
- `#eval` cannot guess the type of the items of an empty chest, which is why the second example states it.

[functions]: https://lean-lang.org/doc/reference/latest/Terms/Function-Types/
[fpil]: https://lean-lang.org/functional_programming_in_lean/Getting-to-Know-Lean/Polymorphism/#implicit-parameters
