namespace MineCarts

structure Cart where
  cargo : String
  weight : Nat
  hazardous : Bool
  deriving Repr, BEq

def cartCount (train : List Cart) : Nat :=
  match train with
  | [] => 0
  | _ :: rest => 1 + cartCount rest

def totalWeight (train : List Cart) : Nat :=
  match train with
  | [] => 0
  | cart :: rest => cart.weight + totalWeight rest

def hasHazard (train : List Cart) : Bool :=
  match train with
  | [] => false
  | cart :: rest => cart.hazardous || hasHazard rest

def heaviest (train : List Cart) : Option Nat :=
  match train with
  | [] => none
  | cart :: rest =>
    match heaviest rest with
    | none => some cart.weight
    | some weight => if cart.weight > weight then some cart.weight else some weight

def addCarts (count : Nat) (cart : Cart) (train : List Cart) : List Cart :=
  match count with
  | 0 => train
  | n + 1 => cart :: addCarts n cart train

end MineCarts
