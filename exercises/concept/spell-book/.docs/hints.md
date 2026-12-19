# Hints

## General

- [Macros][macros] in the Lean reference describes `macro`, `syntax` and `macro_rules`.
- A macro runs while Lean reads your code, so its mistakes show up as compile errors at the place where it is used.

## 1. Double a spell

- An argument is inserted as syntax, not as a value: a spell that appears twice in the expansion is written out twice.

## 2. Chant several spells

- A rule may expand to the same syntax again, as long as each step leaves fewer spells to deal with.
- The last spell of a chant is followed by `!`, but not by a space.

## 3. Repeat a spell

- A number that a macro has computed is a value, and has to become syntax again before it can go into a quotation.
- `Nat` subtraction stops at `0`, so the rules have to say where the repetition ends.

## 4. Hold a spell back

- `c`, `a` and `b` are plain terms, which reach as far as they can: the words between them are what ends each one.

[macros]: https://lean-lang.org/doc/reference/latest/Notations-and-Macros/Macros/
