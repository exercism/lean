namespace EquationEditor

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

theorem double_eq (n : Nat) : double n = 2 * n := by
  unfold double
  omega

theorem double_pos (n : Nat) : n > 0 → double n > 0 := by
  intro h
  unfold double
  omega

theorem small_double (n : Nat) : n < 5 → n < 10 ∧ double n < 10 := by
  intro h
  constructor
  · omega
  · unfold double
    omega

theorem next_three (l : Light) : l.next.next.next = l := by
  cases l <;> rfl

theorem count_append (xs ys : List α) : count (xs ++ ys) = count xs + count ys := by
  induction xs with
  | nil => simp [count]
  | cons x rest ih =>
    simp [count, ih]
    omega

end EquationEditor
