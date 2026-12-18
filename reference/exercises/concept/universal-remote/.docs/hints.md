# Hints

## General

- The [Type Classes][classes] chapter of the Lean reference covers classes and instances.
- [Overloading and Type Classes][fpil] in *Functional Programming in Lean* builds classes and instances step by step.

## 1. Control a TV

- An instance starts with `instance : Device TV where`, followed by one line per method.

## 2. Control a speaker

- Integer division by `10` counts the full steps of `10`.

## 3. Add up the power

- The signature starts with `def totalPower [Device α] (devices : List α)`.
- `Device.powerUsage` works on any `α` with an instance.

## 4. Show a status line

- String interpolation can call both methods.

## 5. Find the device that uses the most power

- Keep the best device so far, and only replace it when another uses strictly more power.
- Both `foldl` and a `for` loop work.

[classes]: https://lean-lang.org/doc/reference/latest/Type-Classes/
[fpil]: https://lean-lang.org/functional_programming_in_lean/Overloading-and-Type-Classes/
