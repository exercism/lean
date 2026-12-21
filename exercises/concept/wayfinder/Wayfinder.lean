namespace Wayfinder

inductive Way (α : Type) where
  | clear (value : α)
  | blocked (reasons : List String)
  deriving Repr, BEq

instance : Monad Way where
  pure value := .clear value
  bind way next :=
    match way with
    | .clear value => next value
    | .blocked reasons => .blocked reasons

/-- The winding stair, whose lowest `water` steps are under water. -/
def stair (water : Nat) : Way String :=
  if water > 12 then .blocked [s!"the stair is {water} steps under water"] else .clear "stair"

/-- The ladder in the air shaft, for a party that carries `load` stone. -/
def ladder (load : Nat) : Way String :=
  if load > 150 then .blocked [s!"the ladder will not hold {load} stone"] else .clear "ladder"

/-- The ore chute, for a party that has `rope` fathoms of rope. -/
def chute (rope : Nat) : Way String :=
  if rope < 40 then .blocked [s!"the chute takes more than {rope} fathoms of rope"] else .clear "chute"

/-- Returns the number of strokes of a tally, or `none` if `mark` is not a tally. -/
def tally (mark : String) : Option Nat :=
  sorry --remove this line and implement the function

/-- Returns the number of the landing that a waymark stands for, if it can be read.
   Arguments:
   1. `names`: the landings that have a name, each with its number
   2. `mark`: the waymark
-/
def readMark (names : List (String × Nat)) (mark : String) : Option Nat :=
  sorry --remove this line and implement the function

instance : Alternative Way where
  failure :=
    sorry --remove this line and implement the method
  orElse first second :=
    sorry --remove this line and implement the method

/-- Returns the advice of the wayfinder, or every reason why no way is clear.
   Arguments:
   1. `water`: the number of steps of the stair that are under water
   2. `load`: the load of the party, in stone
   3. `rope`: the rope of the party, in fathoms
-/
def wayDown (water load rope : Nat) : Way String :=
  sorry --remove this line and implement the function

/-- Returns the first of the `tries` that succeeds, for any alternative. -/
def firstOf {f : Type → Type} [Alternative f] {α : Type} (tries : List (f α)) : f α :=
  sorry --remove this line and implement the function

end Wayfinder
