namespace CollatzExplorer

def digitSum (n : Nat) : Nat :=
  if n < 10 then n else n % 10 + digitSum (n / 10)

def toBinary (n : Nat) : List Nat :=
  if n < 2 then [n] else toBinary (n / 2) ++ [n % 2]

def greatestDivisor (a b : Nat) : Nat :=
  if b = 0 then a else greatestDivisor b (a % b)
termination_by b
decreasing_by exact Nat.mod_lt _ (by omega)

partial def collatzSteps (n : Nat) : Nat :=
  if n <= 1 then 0
  else if n % 2 == 0 then 1 + collatzSteps (n / 2)
  else 1 + collatzSteps (3 * n + 1)

end CollatzExplorer
