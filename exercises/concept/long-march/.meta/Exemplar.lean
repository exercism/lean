namespace LongMarch

def totalPaces (days : List Nat) : Nat :=
  go 0 days
where
  go (acc : Nat) (days : List Nat) : Nat :=
    match days with
    | [] => acc
    | paces :: rest => go (acc + paces) rest

def bestDay (days : List Nat) : Nat :=
  go 0 days
where
  go (best : Nat) (days : List Nat) : Nat :=
    match days with
    | [] => best
    | paces :: rest => go (if paces > best then paces else best) rest

def daysToGoal (days : List Nat) (goal : Nat) : Option Nat :=
  go 0 0 days
where
  go (total count : Nat) (days : List Nat) : Option Nat :=
    match days with
    | [] => none
    | paces :: rest =>
      if total + paces >= goal then some (count + 1)
      else go (total + paces) (count + 1) rest

def longestStreak (days : List Nat) (goal : Nat) : Nat :=
  go 0 0 days
where
  go (current best : Nat) (days : List Nat) : Nat :=
    match days with
    | [] => best
    | paces :: rest =>
      if paces >= goal then
        let current := current + 1
        go current (if current > best then current else best) rest
      else go 0 best rest

end LongMarch
