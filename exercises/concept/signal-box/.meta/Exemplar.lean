namespace SignalBox

/-- The weight of the engine, in stone. -/
def engineWeight : Nat := 40

/-- Returns whether a bridge bears a weight.
   Arguments:
   1. `limit`: the weight that the bridge can bear, in stone
   2. `weight`: the weight to carry across, in stone
-/
def bears (limit weight : Nat) : Bool :=
  weight <= limit

/-- Returns the weight of the engine and all `carts` together. -/
def trainWeight (carts : List Nat) : Nat :=
  match carts with
  | [] => engineWeight
  | weight :: rest => weight + trainWeight rest

/-- Returns the labels of `carts`, numbered from `number`.
   Arguments:
   1. `number`: the number of the first cart
   2. `carts`: the weights of the carts
-/
def labelsFrom (number : Nat) (carts : List Nat) : List String :=
  match carts with
  | [] => []
  | weight :: rest => s!"cart {number}: {weight} stone" :: labelsFrom (number + 1) rest

/-- Returns the labels of `carts`, numbered from `1`. -/
def cartLabels (carts : List Nat) : List String :=
  labelsFrom 1 carts

/-- Returns the weight of whatever carries the tail lamp of the train. -/
def lampWeight (carts : List Nat) : Nat :=
  match carts.getLast? with
  | some weight => weight
  | none => engineWeight

/-- Returns the signal for a train that wants to cross a bridge.
   Arguments:
   1. `limit`: the weight that the bridge can bear, in stone
   2. `carts`: the weights of the carts
-/
def signal (limit : Nat) (carts : List Nat) : String :=
  if bears limit (trainWeight carts) then "clear" else "halt"

end SignalBox
