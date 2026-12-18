namespace ForkingTunnels

inductive Cave where
  | deadEnd
  | chamber (name : String) (oil : Nat) (left right : Cave)
  deriving Repr, BEq

def chamberCount : Cave → Nat
  | .deadEnd => 0
  | .chamber _ _ left right => 1 + chamberCount left + chamberCount right

def depth : Cave → Nat
  | .deadEnd => 0
  | .chamber _ _ left right =>
    let l := depth left
    let r := depth right
    1 + (if l > r then l else r)

def totalOil : Cave → Nat
  | .deadEnd => 0
  | .chamber _ oil left right => oil + totalOil left + totalOil right

def route : Cave → List String
  | .deadEnd => []
  | .chamber name _ left right => name :: (route left ++ route right)

def refill (hours : Nat) : Cave → Cave
  | .deadEnd => .deadEnd
  | .chamber name oil left right => .chamber name (oil + hours) (refill hours left) (refill hours right)

end ForkingTunnels
