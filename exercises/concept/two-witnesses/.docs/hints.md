# Hints

## General

- [Booleans][bool] in the Lean reference covers `Bool` and its operators.
- [Types][fpil] in *Functional Programming in Lean* introduces the types you meet first.
- The table of [boolean operators][bool-operators] has what the first three tasks need.

## 4. Check that two accounts agree

- Boolean values can be compared, like numbers.

## 5. Check that only one witness saw her

- Compare what this function returns with what `accountsAgree` returns for the same two values.
- `!` applies to what comes right after it: `!a && b` means `(!a) && b`.

[bool]: https://lean-lang.org/doc/reference/latest/Basic-Types/Booleans/
[bool-operators]: https://lean-lang.org/doc/reference/latest/Basic-Types/Booleans/#The-Lean-Language-Reference--Basic-Types--Booleans--Syntax
[fpil]: https://lean-lang.org/functional_programming_in_lean/Getting-to-Know-Lean/Types/
