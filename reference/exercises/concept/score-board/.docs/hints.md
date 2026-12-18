# Hints

## General

- The [Maps and Sets][maps] chapter of the Lean reference describes the functions on hash maps.

## 1. Add a team

- `contains` tells you whether the team is already on the board.

## 2. Show a team's score

- `board[name]?` returns an `Option`, which you can `match` on.

## 3. Record a match

- A helper function that adds points to one team, using `alter`, saves work.
- Adding `0` points still adds the team to the board.

## 4. Count all points

- `fold` can add up the values.

[maps]: https://lean-lang.org/doc/reference/latest/Basic-Types/Maps-and-Sets/
