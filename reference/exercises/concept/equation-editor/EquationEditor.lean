namespace EquationEditor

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

theorem double_eq (n : Nat) : double n = 2 * n := by
  sorry --remove this line and implement the proof

theorem keypad (n : Nat) : n < 5 → double n < 10 ∧ count [n, double n] = 2 := by
  sorry --remove this line and implement the proof

theorem next_three (v : View) : v.next.next.next = v := by
  sorry --remove this line and implement the proof

theorem count_append (xs ys : List α) : count (xs ++ ys) = count xs + count ys := by
  sorry --remove this line and implement the proof

theorem count_twice (xs : List α) : count (xs ++ xs) = count xs + count xs := by
  sorry --remove this line and implement the proof

end EquationEditor
