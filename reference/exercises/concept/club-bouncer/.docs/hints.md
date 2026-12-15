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

[subtypes]: https://lean-lang.org/doc/reference/latest/Basic-Types/Subtypes/
