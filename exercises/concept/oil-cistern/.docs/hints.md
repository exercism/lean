# Hints

## General

- [Mutable References][refs] in the Lean reference describes `IO.Ref` and its operations.
- A ref is created by an action, so its name is bound with `←`, and not with `:=`.

## 1. Build a cistern

- A structure can have a ref as a field, but the ref has to exist before the structure is built.

## 2. Draw oil

- `Nat` subtraction stops at `0`, so taking more than there is does not fail: it quietly gives a wrong count of what came out.
- The introduction shows an operation that changes a ref and returns an answer in one step.

## 3. Refill the cistern

- The answer depends on the level before the refill, which is gone once the ref is set.

## 4. Fill the lamps

- The level changes while the loop runs, so it has to be read again for every lamp.
- `let mut` is still the right tool for a count that only this function needs.

## 5. Count the visits

- The ref has to be created once for each tally, and not once for each time that the tally runs.

[refs]: https://lean-lang.org/doc/reference/latest/IO/Mutable-References/
