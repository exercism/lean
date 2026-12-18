namespace BottomlessStair

def digitSum (n : Nat) : Nat :=
  if n < 10 then n else n % 10 + digitSum (n / 10)

def toBinary (n : Nat) : List Nat :=
  if n < 2 then [n] else toBinary (n / 2) ++ [n % 2]

def gcd (a b : Nat) : Nat :=
  if b = 0 then a else gcd b (a % b)
termination_by b
decreasing_by exact Nat.mod_lt _ (by omega)

partial def highestLanding (n : Nat) : Nat :=
  if n <= 1 then n
  else
    let rest := if n % 2 == 0 then highestLanding (n / 2) else highestLanding (3 * n + 1)
    if n > rest then n else rest

end BottomlessStair
