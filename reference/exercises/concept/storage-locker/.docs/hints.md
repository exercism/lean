# Hints

## General

- Write `α` as `\a` in most editors.
- The [Function Types][functions] chapter of the Lean reference explains implicit parameters.

## 1. Store an item

- The type of `store` is `Locker α → α → Locker α`.
- `++` adds a list at the end of another.

## 2. Swap the contents of two lockers

- The result is a pair, `Locker α × Locker α`.

## 3. Change what is inside

- The function has the type `α → β`, and the result is a `Locker β`.
- `List.map` does most of the work.

## 4. Take an item out

- The result has the type `Option (α × Locker α)`.
- `match` on the items of the locker.

[functions]: https://lean-lang.org/doc/reference/latest/Terms/Function-Types/
