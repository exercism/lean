# Hints

## General

- The [Propositions][props] chapter of the Lean reference explains `Prop` and the connectives.

## 1. Double three

- Lean can compute `double 3`, so `rfl` works.

## 2. Three is small

- Both `rfl` and `by decide` work.

## 3. Two facts at once

- A proof of `∧` is a pair `⟨_, _⟩`.

## 4. One of two

- Only the right side is true, so use `Or.inr`.

## 5. All squares are below twenty

- `by decide` can check every element of a given list.

## 6. Check a list

- `decide (∀ x ∈ xs, x < 10)` turns the proposition into a `Bool`.

[props]: https://lean-lang.org/doc/reference/latest/The-Type-System/Propositions/
