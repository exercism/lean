# Instructions

You are building an equation editor, which simplifies formulas before showing them.
The simplifications rely on a few facts about its functions, and you will prove them.

These definitions are given in the file you start with:

```lean
def double (n : Nat) : Nat := n + n

inductive Light where
  | red
  | yellow
  | green

def Light.next : Light → Light
  | .red => .green
  | .green => .yellow
  | .yellow => .red

def count : List α → Nat
  | [] => 0
  | _ :: rest => 1 + count rest
```

The exercise file states each theorem, and you replace its `sorry` with a tactic proof.
The program only compiles if every proof is correct.

## 1. Double is times two

Prove `double_eq (n : Nat) : double n = 2 * n`.

## 2. Double keeps numbers positive

Prove `double_pos (n : Nat) : n > 0 → double n > 0`.

## 3. Small numbers stay small

Prove `small_double (n : Nat) : n < 5 → n < 10 ∧ double n < 10`.

## 4. Three steps come back

The editor uses `Light` to colour its buttons.

Prove `next_three (l : Light) : l.next.next.next = l`.

## 5. Counting joined lists

Prove `count_append (xs ys : List α) : count (xs ++ ys) = count xs + count ys`.
