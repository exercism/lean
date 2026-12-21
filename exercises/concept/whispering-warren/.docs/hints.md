# Hints

## General

- [Mutual Inductive Types][mutual-types] and [Mutual Recursion][mutual-functions] in the Lean reference describe both kinds of `mutual` block.
- A function on a chamber usually needs a partner: a function on a passage, declared in the same `mutual` block.
  You can put the function of the exercise file into such a block, as long as its name and its type stay the same.

## 1. Draw the warren

- Lean does not report a misspelled or misplaced type name in a signature as unknown: it quietly treats the name as a type parameter, and the errors then appear in other places.
  So the types have to be called exactly `Chamber` and `Passage`, and stand above the functions that use them.
- The order of a constructor's fields is the order in which the examples write them.

## 2. Listen to the echoes

- Neither function calls itself.

## 3. Count the chambers

- The introduction shows how a function calls itself on every element of a list.

## 4. Measure the longest way

- The longest way leaves through one exit only, and the length of that passage is a part of it.
- A list of numbers may be empty, so its largest value needs a starting value.

## 5. Find the dead ends

- A chamber that is a dead end is itself the whole answer for that chamber.

[mutual-types]: https://lean-lang.org/doc/reference/latest/The-Type-System/Inductive-Types/#mutual-inductive-types
[mutual-functions]: https://lean-lang.org/doc/reference/latest/Definitions/Recursive-Definitions/#mutual-syntax
