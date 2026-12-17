namespace MineCarts

structure Cart where
  cargo : String
  weight : Nat
  hazardous : Bool
  deriving Repr, BEq

/-- Returns the number of carts in `train`. -/
def cartCount (train : List Cart) : Nat :=
  sorry --remove this line and implement the function

/-- Returns the total weight of the carts in `train`, in stone. -/
def totalWeight (train : List Cart) : Nat :=
  sorry --remove this line and implement the function

/-- Returns whether at least one cart of `train` carries dangerous cargo. -/
def hasHazard (train : List Cart) : Bool :=
  sorry --remove this line and implement the function

/-- Returns the weight of the heaviest cart of `train`, or `none` for an empty train. -/
def heaviest (train : List Cart) : Option Nat :=
  sorry --remove this line and implement the function

/-- Returns the train with copies of a cart coupled to its front.
   Arguments:
   1. `count`: the number of carts to couple
   2. `cart`: the cart to copy
   3. `train`: the train
-/
def addCarts (count : Nat) (cart : Cart) (train : List Cart) : List Cart :=
  sorry --remove this line and implement the function

end MineCarts
