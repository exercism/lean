# Hints

## General

- [Basic Classes][operators] in the Lean reference lists the class behind each operator.
- [Arithmetic Classes][fpil] in *Functional Programming in Lean* shows how to overload operators.

## 1. Write the starting point as `0`

- An `OfNat` instance for `0` covers that one literal: `(1 : Vec2)` remains an error.
- The method of `OfNat` takes no argument: it is the value that the literal stands for.

## 2. Add and subtract vectors

- The method of a class is not named after the symbol, which is why the instances in the exercise file say `add` and `sub`.

## 4. Repeat a stride

- `HMul` names three types: the left side, the right side and the result, so `3 * v` and `v * 3` are two different instances.

## 5. Plot a course

- The list holds one position more than there are strides.

## 6. Measure a distance

- The `numbers` concept showed how to get the size of an `Int` as a `Nat`.

[operators]: https://lean-lang.org/doc/reference/latest/Type-Classes/Basic-Classes/
[fpil]: https://lean-lang.org/functional_programming_in_lean/Overloading-and-Type-Classes/Standard-Classes/#arithmetic-classes
