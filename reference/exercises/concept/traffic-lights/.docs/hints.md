# Hints

## General

- [Inductive Types][inductive] in the Lean reference covers `inductive`.

## 1. Define the colours

- List each constructor on its own line, after a `|`.
- End the definition with `deriving Repr, BEq`.

## 2. Change the light

- Match on the colour, with one pattern for each constructor.

## 3. Decide who can go

- You can match on the colour and the emergency flag at the same time.

## 4. Time each colour

- Matching on two values lets you handle `yellow` with one pattern: `| .yellow, _ => …`.

## 5. Time a full cycle

- Call `duration` once for each colour, and add the results.

[inductive]: https://lean-lang.org/doc/reference/latest/The-Type-System/Inductive-Types/
