namespace LensGrinder

/-- The four steps at the bench. -/
def grind (blank : Nat) : Nat := blank * 2
def polish (blank : Nat) : Nat := blank + 3
def tint (blank : Nat) : Nat := blank * 10
def mount (blank : Nat) : Nat := blank + 1

/-- Polishes a blank, then tints it. -/
def polishAndTint : Nat → Nat :=
  sorry --remove this line and implement the function

/-- Returns the clarity of `blank` after all four steps. -/
def fullBench (blank : Nat) : Nat :=
  sorry --remove this line and implement the function

/-- Returns the whole bench, with the step `extra` between tinting and mounting. -/
def customBench (extra : Nat → Nat) : Nat → Nat :=
  sorry --remove this line and implement the function

/-- Returns whether `blank`, after the full bench, has a clarity divisible by 3. -/
def showsInk (blank : Nat) : Bool :=
  sorry --remove this line and implement the function

end LensGrinder
