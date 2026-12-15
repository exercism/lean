# Instructions

You are building an equation editor.
To show formulas quickly, it takes shortcuts: instead of computing something again, it relies on facts about its own functions.
A test would check such a shortcut on a few formulas.
You will prove each fact instead, so that it holds for every formula, and Lean checks it again every time the editor is compiled.

These definitions are given in the file you start with:

```lean
def double (n : Nat) : Nat := n + n

def count : List α → Nat
  | [] => 0
  | _ :: rest => 1 + count rest

inductive View where
  | formula
  | steps
  | graph
  deriving Repr, BEq

def View.next : View → View
  | .formula => .steps
  | .steps => .graph
  | .graph => .formula
```

The editor stores a sum such as `3 + x + 7` as the list of its terms, so `count` gives the number of terms.
The view button switches between showing the formula, the steps of a calculation, and a graph.

The exercise file states each theorem, and you replace its `sorry` with a tactic proof.
The program only compiles if every proof is correct.

## 1. Writing `x + x` as `2 * x`

The editor shows `x + x` as `2 * x`.

Prove `double_eq (n : Nat) : double n = 2 * n`.

## 2. Doubling on the keypad

When the user doubles a number below `5`, the editor shows the number and its double as two keys of its keypad, which has the digits `0` to `9`.

Prove `keypad (n : Nat) : n < 5 → double n < 10 ∧ count [n, double n] = 2`.
Start with `intro`, then split the goal with `constructor`.

## 3. Three presses come back

Prove `next_three (v : View) : v.next.next.next = v`.

## 4. Counting joined sums

When the user joins two sums, the editor adds up their numbers of terms instead of counting again.

Prove `count_append (xs ys : List α) : count (xs ++ ys) = count xs + count ys`.

## 5. A sum added to itself

When the user adds a sum to itself, the editor counts the terms once and adds that number to itself.

Prove `count_twice (xs : List α) : count (xs ++ xs) = count xs + count xs`.
Use `exact` with the theorem of task 4.
