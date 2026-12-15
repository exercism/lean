# Hints

## General

- [Optional Values][option] in the Lean reference lists the functions on `Option`.
- [Option][fpil] in *Functional Programming in Lean* introduces `Option`.

## 1. Find the treasure

- Match on the room number, and return `some` for the three rooms with gold.

## 2. Write the map note

- Match on `treasureIn room`, with one case for `some gold` and one for `none`.
- `if let some gold := treasureIn room then … else …` works too.

## 3. Count the gold

- `getD` gives a default value when there is no gold.

## 4. Use a lucky charm

- `map` changes the value inside an option, and leaves `none` alone.

## 5. Open a door

- `roomBehind` and `treasureIn` can both fail, and `bind` chains them.

## 6. Search two rooms

- `<|>` keeps the first option that holds a value.

[option]: https://lean-lang.org/doc/reference/latest/Basic-Types/Optional-Values/
[fpil]: https://lean-lang.org/functional_programming_in_lean/Getting-to-Know-Lean/Polymorphism/#Option
