# Hints

## General

- The [Tactic Reference][tactics] of the Lean reference describes every tactic.
- [Interlude: Tactics, Induction, and Proofs][fpil] in *Functional Programming in Lean* works through proofs with tactics.
- Read the goal after each step. VS Code with the Lean extension, and the Lean web editor, show it next to the proof; Exercism's online editor does not.

## 1. Writing `x + x` as `2 * x`

- `omega` cannot see inside `double` until you unfold it.

## 2. Doubling on the keypad

- After `constructor`, each of the two goals needs its own proof, marked with `·`.
- Lean can compute `count` of a list with two elements.

## 3. Three presses come back

- `cases` splits the proof into one case per view.

## 4. Counting joined sums

- Use `induction xs with`, with the cases `nil` and `cons x rest ih`.
- In each case, `simp [count]` unfolds `count`, and adding `ih` to the list also uses the induction hypothesis.
- `omega` can finish the `cons` case.

## 5. A sum added to itself

- A theorem with parameters is used like a function: `count_append xs ys` proves the fact for those two lists.

[tactics]: https://lean-lang.org/doc/reference/latest/Tactic-Proofs/Tactic-Reference/
[fpil]: https://lean-lang.org/functional_programming_in_lean/Interlude___-Tactics___-Induction___-and-Proofs/
