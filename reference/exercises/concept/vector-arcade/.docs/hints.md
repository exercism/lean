# Hints

## General

- The [Basic Classes][operators] chapter of the Lean reference lists the class behind each operator.
- [Arithmetic][fpil] in *Functional Programming in Lean* lists the class behind each arithmetic operator.

## 1. Add and subtract vectors

- An instance of `Add` defines `add`, and an instance of `Sub` defines `sub`.

## 2. Flip a vector

- An instance of `Neg` defines `neg`.

## 3. Scale a vector

- An instance of `HMul` defines `hMul`.
- Lean converts the `Nat` to an `Int` for you when you multiply it by an `Int`.

## 4. Write the zero vector as `0`

- An instance of `OfNat` defines `ofNat`.

## 5. Plot a trajectory

- The position after `k` steps is the start plus `k` times the velocity.
- `List.range (steps + 1)` is the list of numbers from `0` to `steps`.

## 6. Measure a distance

- Subtract the two positions first.
- `Int.natAbs` returns the absolute value of an `Int`, as a `Nat`.

[operators]: https://lean-lang.org/doc/reference/latest/Type-Classes/Basic-Classes/
[fpil]: https://lean-lang.org/functional_programming_in_lean/Overloading-and-Type-Classes/Standard-Classes/#arithmetic-classes
