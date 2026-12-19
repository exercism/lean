# Hints

## General

- [Maps and Sets][maps] in the Lean reference describes every function on hash maps.
- The stub opens the `Std` namespace, so `HashMap` and `Std.HashMap` are the same type there.

## 1. Add a duelist

- `insert` does not keep the old value of a key that is already in the map.

## 2. Read out a score

- Looking up a key gives an `Option`, because the key may be missing.

## 3. Record a duel

- The loser of a duel gets no points, and still has to be on the tally afterwards.
- `modify` does nothing when the key is missing: the introduction shows a function that also covers that case.

## 4. Count all points

- A fold over a map hands its function three values, where a fold over a list hands it two.

[maps]: https://lean-lang.org/doc/reference/latest/Basic-Types/Maps-and-Sets/
