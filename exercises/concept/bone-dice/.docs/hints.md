# Hints

## General

- [Random Numbers][random] in the Lean reference describes `IO.rand`, `StdGen` and `randNat`.
- Generators made from seeds that lie close together often start with the same number, and go apart only after that.
  Try seeds that are far apart before you decide that something is wrong.

## 1. Roll the dice

- A generator that is used twice gives the same number twice.

## 2. Roll many dice

- The generator that comes back has to be the one that is left after the last roll, or the next game repeats this one.

## 3. Draw a lot

- Both ends of the range of `randNat` are included, and the last position of a list is not its length.
- An empty cup has no last position, and no call of `randNat` should be spent on it.

## 4. Draw every lot

- The number of draws is known before the first one.
- Each draw needs the cup and the generator that the draw before it left.

## 5. Play a game again

- The generator of `IO.rand` belongs to the whole program, so there is none to pass along: the seed is set by an action of its own.

[random]: https://lean-lang.org/doc/reference/latest/IO/Random-Numbers/
