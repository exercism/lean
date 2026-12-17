# Hints

## General

- [Linked Lists][list] in the Lean reference describes every function on lists.
- The `·` shorthand for small functions also works with a field: `(·.name)` takes a supply and gives its name.

## 2. Find what ran out

- The order of the steps matters: once a supply has been turned into its name, its other fields are gone.

## 3. Count the cost of the week

- `foldl` hands its function the running total first and the element second, and `foldr` does it the other way round.

## 4. Find the dead weight

- Searching a list gives the whole supply, inside an `Option`, and the task asks for a name.
- The `option` concept showed how to change the value inside an `Option` without taking it apart.

## 5. Write the restock list

- Subtraction on `Nat` stops at `0`, so it matters which supplies reach the step that subtracts.

[list]: https://lean-lang.org/doc/reference/latest/Basic-Types/Linked-Lists/
