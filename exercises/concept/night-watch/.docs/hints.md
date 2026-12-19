# Hints

## General

- The [Tactic Reference][tactics] in the Lean reference describes every tactic in detail.
- [Interlude: Tactics, Induction, and Proofs][fpil] in *Functional Programming in Lean* walks through proofs by induction.
- Lean cannot compute `OnWatch`, `Lit` or any other of the axioms, so `rfl`, `decide` and `simp` have nothing to work with: the facts have to be combined.
- A fact that starts with `∀ c` is about every member of the crew, and has to be told which one you mean before it can be used.

## 1. Find who had the chance

- No single fact leads from the watch to the chance, and the result of one fact can be handed to another.

## 2. Name a suspect

- A theorem that you have already proved is a known fact, just like an axiom.

## 3. Hear the alibis

- Nothing can be said about a member of the crew who is not named, so the proof has to look at each of them in turn.
- A proof of `∨` commits to one side, and the side differs from one member of the crew to the next.

## 4. Read the candle

- `omega` knows about numbers, but not about `burned`: it sees a name where you see a formula.

## 5. Rule out a stranger

- The induction hypothesis is a fact like any other, and can be handed to another fact.

## 6. Close the inquest

- `verdict` asks for three things, in the order in which its statement lists them, and the first of them is a statement about every lantern.

[tactics]: https://lean-lang.org/doc/reference/latest/Tactic-Proofs/Tactic-Reference/
[fpil]: https://lean-lang.org/functional_programming_in_lean/Interlude___-Tactics___-Induction___-and-Proofs/
