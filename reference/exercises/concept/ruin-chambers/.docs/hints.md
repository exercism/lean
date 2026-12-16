# Hints

## General

- [Inductive Types][inductive] in the Lean reference covers constructors with data.
- [Datatypes and Patterns][fpil] in *Functional Programming in Lean* shows constructors with data and `match`.

## 1. Define the chambers

- The data of a constructor is declared like the parameters of a function.
- Lean does not report a misspelled or misplaced type name in a signature as unknown: it quietly treats the name as a type parameter, and the errors then appear in other places.
  So the type has to be called exactly `Chamber`, and stand above the functions that use it.

## 2. Calculate the area

- A pattern gives names to the data of a constructor, in the order of its declaration.

## 3. Calculate the wall length

- A name that a pattern binds and nothing uses is an error on this track: write `_` in its place.

## 4. Rescale a chamber

- A function that returns a `Chamber` has to build one with a constructor in every case.

## 5. Pick the larger chamber

- Check your comparison against the example with two equal areas.

[inductive]: https://lean-lang.org/doc/reference/latest/The-Type-System/Inductive-Types/
[fpil]: https://lean-lang.org/functional_programming_in_lean/Getting-to-Know-Lean/Datatypes-and-Patterns/
