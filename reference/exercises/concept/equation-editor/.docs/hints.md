# Hints

## General

- The [Tactic Reference][tactics] of the Lean reference describes every tactic.
- Read the goal after each step.

## 1. Double is times two

- `unfold double` turns the goal into a fact that `omega` can prove.

## 2. Double keeps numbers positive

- Start with `intro h`.

## 3. Small numbers stay small

- After `intro h`, `constructor` splits the goal in two.

## 4. Three steps come back

- `cases l <;> rfl` checks every colour.

## 5. Counting joined lists

- Use `induction xs with`, with the cases `nil` and `cons x rest ih`.
- In each case, `simp [count]` unfolds `count`, and `simp [count, ih]` also uses the induction hypothesis.
- `omega` can finish the `cons` case.

[tactics]: https://lean-lang.org/doc/reference/latest/Tactic-Proofs/Tactic-Reference/
