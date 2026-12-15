# Hints

## General

- The [Subtypes][subtypes] section of the Lean reference explains how subtypes work.

## 1. Check an age

- Follow `mkPercent` from the introduction.

## 2. Check for adults

- `.val` returns the number inside the age.

## 3. Have a birthday

- `mkAge` already checks the new age.

## 4. Let guests in

- `filterMap` can check each guest, and keep only the names it should.
- Both `Option.bind` and a `match` on `mkAge` work.

## 5. Charge the entry fee

- `fees[i]` needs a proof that `i < 131`, and `age.property` says that `age.val ≤ 130`.
- Lean often finds that proof by itself from `age.property`. If it does not, `fees[age.val]'(Nat.lt_succ_of_le age.property)` gives it.

[subtypes]: https://lean-lang.org/doc/reference/latest/Basic-Types/Subtypes/
