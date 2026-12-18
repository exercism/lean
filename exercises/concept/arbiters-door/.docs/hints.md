# Hints

## General

- [Propositions][props] in the Lean reference explains `Prop` and the connectives.
- [Interlude: Propositions, Proofs, and Indexing][fpil] in *Functional Programming in Lean* introduces propositions and proofs.
- A theorem's statement is the type of its proof.
  When Lean rejects a proof, the error shows the type it expected next to the type your proof has.

## 1. Read the first numeral

- Both sides of this claim are numbers that Lean can compute.

## 2. Read two more

- The brackets around a pair of proofs are `⟨` and `⟩`, typed as `\<` and `\>`, not the comparison signs `<` and `>`.

## 3. Settle a doubtful reading

- A proof of `∨` has to commit to one side, so find out which reading is true before you write it.

## 4. Find the pattern

- This claim is not an equation between two values, so the proof of task 1 does not fit it.
- The numbers on the plate are given, which is what lets Lean check all of them.

## 5. Check any plate

- A proposition is not a `Bool`, so a function cannot return it as it is.
  The last section of the introduction shows how to get from one to the other.

## 6. Follow two trails

- Lean cannot compute `Entered`, so neither `rfl` nor `by decide` works here: the only way forward is to use the axioms.
- A fact that starts with `∀ t` is about every traveler, and has to be told which one you mean before you can use it.

## 7. Answer the Arbiter

- Try both halves of the claim for each traveler: a half is only proved if some fact leads to it.
- A theorem you have already proved is a known fact, just like an axiom.

[props]: https://lean-lang.org/doc/reference/latest/The-Type-System/Propositions/
[fpil]: https://lean-lang.org/functional_programming_in_lean/Interlude___-Propositions___-Proofs___-and-Indexing/
