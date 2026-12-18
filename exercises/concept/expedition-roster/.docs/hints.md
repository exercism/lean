# Hints

## General

- [Structures and Constructors][structures] in the Lean reference covers creating and updating structures.
- [Structures][fpil] in *Functional Programming in Lean* shows how to define, create and update structures.

## 1. Define the roster entry

- A default value is part of the declaration of its field.
- Lean does not report a misspelled or misplaced type name in a signature as unknown: it quietly treats the name as a type parameter, and the errors then appear in other places.
  So the type has to be called exactly `Member`, and stand above the functions that use it.

## 2. Enlist a member

- A field that has a default value can be left out when you build a structure.

## 3. Have a hard day

- A structure is never changed in place: an update makes a copy that differs in the fields you name.
- Subtraction on `Nat` never goes below `0`.

## 4. Promote a member

- The restored stamina depends on the new rank, not on the old one.

## 5. Buy a tonic

- A member with exactly `10` coins can pay.
- One update can change several fields at once.

[structures]: https://lean-lang.org/doc/reference/latest/Terms/Structures-and-Constructors/
[fpil]: https://lean-lang.org/functional_programming_in_lean/Getting-to-Know-Lean/Structures/
