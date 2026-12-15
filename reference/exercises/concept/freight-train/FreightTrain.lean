namespace FreightTrain

structure Wagon where
  cargo : String
  tons : Nat
  hazardous : Bool
  deriving Repr, BEq

/-- Returns the number of wagons in `train`. -/
def wagonCount (train : List Wagon) : Nat :=
  sorry --remove this line and implement the function

/-- Returns the total weight of the wagons in `train`, in tons. -/
def totalWeight (train : List Wagon) : Nat :=
  sorry --remove this line and implement the function

/-- Returns whether at least one wagon of `train` carries dangerous cargo. -/
def hasHazard (train : List Wagon) : Bool :=
  sorry --remove this line and implement the function

/-- Returns the weight of the heaviest wagon of `train`, or `none` for an empty train. -/
def heaviest (train : List Wagon) : Option Nat :=
  sorry --remove this line and implement the function

/-- Returns the train with copies of a wagon added to its front.
   Arguments:
   1. `count`: how many wagons to add
   2. `wagon`: the wagon to add
   3. `train`: the train to add the wagons to
-/
def addWagons (count : Nat) (wagon : Wagon) (train : List Wagon) : List Wagon :=
  sorry --remove this line and implement the function

end FreightTrain
