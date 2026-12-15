# Hints

## General

- The [Type Classes][classes] chapter of the Lean reference covers classes and instances.

## 1. Control a TV

- An instance starts with `instance : Device TV where`, followed by one line per method.

## 2. Control a speaker

- Integer division by `10` counts the full steps of `10`.

## 3. Add up the power

- The signature starts with `def totalPower [Device α] (devices : List α)`.
- `Device.powerUsage` works on any `α` with an instance.

## 4. Show a status line

- String interpolation can call both methods.

## 5. Find the hungriest device

- Keep the best device so far, and only replace it when another uses strictly more power.
- Both `foldl` and a `for` loop work.

[classes]: https://lean-lang.org/doc/reference/latest/Type-Classes/
