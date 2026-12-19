namespace RelicKeeper

class Relic (α : Type) where
  label : α → String
  draw : α → Nat

structure Lantern where
  maker : String
  facets : Nat
  lit : Bool
  deriving Repr

structure Chime where
  room : String
  volume : Nat
  deriving Repr

-- Define the `Relic` instance for `Lantern` here.

instance : Relic Chime where
  label chime :=
    sorry --remove this line and implement the method
  draw chime :=
    sorry --remove this line and implement the method

/-- Returns how many sparks all `relics` draw together. -/
def totalDraw [Relic α] (relics : List α) : Nat :=
  sorry --remove this line and implement the function

/-- Returns the status line of `relic`. -/
def statusLine [Relic α] (relic : α) : String :=
  sorry --remove this line and implement the function

/-- Returns the label of the relic in `relics` that draws the most sparks, if there is one. -/
def mostDraw [Relic α] (relics : List α) : Option String :=
  sorry --remove this line and implement the function

end RelicKeeper
