namespace LensGrinder

def grind (blank : Nat) : Nat := blank * 2
def polish (blank : Nat) : Nat := blank + 3
def tint (blank : Nat) : Nat := blank * 10
def mount (blank : Nat) : Nat := blank + 1

def polishAndTint : Nat → Nat :=
  tint ∘ polish

def fullBench (blank : Nat) : Nat :=
  blank |> grind |> polish |> tint |> mount

def customBench (extra : Nat → Nat) : Nat → Nat :=
  mount ∘ extra ∘ tint ∘ polish ∘ grind

def showsInk (blank : Nat) : Bool :=
  (· % 3 == 0) <| fullBench blank

end LensGrinder
