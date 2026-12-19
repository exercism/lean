# Hints

## General

- [Subtypes][subtypes] in the Lean reference describes subtypes and their two parts.
- A `Load` is not a `Nat`: it is a number together with a proof, and the number is its `val`.

## 1. Weigh a traveler

- Building a `Load` takes a proof that the number is at most `130`, and an `if` can give that proof a name: the last section of the introduction builds a value this way.

## 3. Add a stone

- The proof inside a load says nothing about the number after it, so the heavier load needs a proof of its own.
- You already have a function that finds such a proof, or reports that there is none.

## 4. Send the heavy ones alone

- The weights in the list are plain numbers that nobody has checked yet.

## 5. Pay the toll

- A lookup in a `Vector` wants a proof that the index is in range, and Lean searches the facts in scope for it: a load carries the fact that it needs.

[subtypes]: https://lean-lang.org/doc/reference/latest/Basic-Types/Subtypes/
