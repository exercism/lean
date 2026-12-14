# Hints

## General

- [Optional Values][option] in the Lean reference lists the functions on `Option`.

## 1. Find the treasure

- Match on the room number, and return `some` for the three rooms with gold.

## 2. Count the gold

- `getD` gives a default value when there is no gold.

## 3. Use a lucky charm

- `map` changes the value inside an option, and leaves `none` alone.

## 4. Open a locked door

- `keyRoom` and `treasureIn` can both fail, and `bind` chains them.

## 5. Search two rooms

- `<|>` keeps the first option that holds a value.

[option]: https://lean-lang.org/doc/reference/latest/Basic-Types/Optional-Values/
