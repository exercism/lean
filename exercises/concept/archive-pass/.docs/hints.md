# Hints

## General

- [The `do` notation][do] in the Lean reference describes every form a `do` block can take.
- [`do`-Notation for Monads][fpil] in *Functional Programming in Lean* shows how `do` replaces nested matches.

## 1. Check the age

- Reading a number from text gives an `Option`, and this function returns an `Except`: a missing number has to become an error with a message.

## 2. Check the name

- Removing the spaces gives a slice, which is not a `String` until it is copied.

## 3. Check the whole pass

- In a `do` block for `Except`, `←` takes the value out of a result, and the first error ends the whole block.
- The last line of the block has to wrap the pass in a result again.

## 4. Check the whole crew

- A `for` loop inside a `do` block for `Except` stops at the first error without any help.

[do]: https://lean-lang.org/doc/reference/latest/Functors___-Monads-and--do--Notation/Syntax/
[fpil]: https://lean-lang.org/functional_programming_in_lean/Monads/do--Notation-for-Monads/
