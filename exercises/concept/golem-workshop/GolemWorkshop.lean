namespace GolemWorkshop

inductive Part where
  | head
  | arm
  | wheel
  deriving Repr

structure Stock where
  heads : Nat
  arms : Nat
  wheels : Nat
  deriving Repr, BEq

inductive Model where
  | scout
  | lifter
  deriving Repr

abbrev Workshop := ExceptT String (StateM Stock)

/-- Removes one `part` from the stock, or fails if there is none left. -/
def takePart (part : Part) : Workshop Unit :=
  sorry --remove this line and implement the function

/-- Takes the parts of `model` from the stock, and returns a message. -/
def buildGolem (model : Model) : Workshop String :=
  sorry --remove this line and implement the function

/-- Builds the golems in order, and returns how many were built, with the stock left.
   Arguments:
   1. `models`: the models to build
   2. `stock`: the stock at the start
-/
def buildAll (models : List Model) (stock : Stock) : Except String Nat × Stock :=
  sorry --remove this line and implement the function

end GolemWorkshop
