# Hints

## General

- The [Subtypes][subtypes] section of the Lean reference explains how subtypes work.

## 1. Check an age

- `if h : n ≤ 130 then some ⟨n, h⟩ else none` builds the age with its proof.

## 2. Check for adults

- `.val` returns the number inside the age.

## 3. Have a birthday

- `mkAge` already checks the new age.

## 4. Let guests in

- `filterMap` can check each guest, and keep only the names it should.
- Both `Option.bind` and a `match` on `mkAge` work.

[subtypes]: https://lean-lang.org/doc/reference/latest/Basic-Types/Subtypes/
