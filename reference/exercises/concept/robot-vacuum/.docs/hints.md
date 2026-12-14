# Hints

## General

- [Namespaces and Sections][namespaces] in the Lean reference covers namespaces and `open`.
- A function called `Robot.charge` can be called as `r.charge` when `r` is a `Robot`.

## 1. Charge the battery

- Name the new battery level with `let`, and keep it at or below `100` with `if`.

## 2. Turn around

- Match on the direction, with one pattern for each constructor.

## 3. Move

- Match on the direction to find the new position.

## 4. Clean a square

- `r |>.move .north` means `r.move .north`, and can be followed by more `|>.` steps.

[namespaces]: https://lean-lang.org/doc/reference/latest/Namespaces-and-Sections/
