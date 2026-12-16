# Hints

## General

- [Floating-Point Numbers][float] in the Lean reference lists the functions on `Float`.

## 1. Calculate the coal needed

- Lean does not mix a `Nat` and a `Float` in one calculation: the distance has to be converted first.
- A whole number written next to a `Float` is read as a `Float`, so `x / 2` works when `x` is a `Float`.

## 4. Count the coaling stops

- Work out how far one bunker takes the Heron before you count bunkers.
- A trip that ends exactly on an empty bunker is the case to test your rounding on.
- There is no direct conversion from `Float` to `Nat`: the introduction shows the way through a fixed-size integer.

[float]: https://lean-lang.org/doc/reference/latest/Basic-Types/Floating-Point-Numbers/
