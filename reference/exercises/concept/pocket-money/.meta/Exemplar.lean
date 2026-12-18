namespace PocketMoney

structure Cents where
  value : Nat
  deriving Repr, BEq

structure Coins where
  fifties : Nat
  twenties : Nat
  tens : Nat
  ones : Nat
  deriving Repr, BEq

def balanceAfter (balance : Int) (allowance spent : Nat) : Int :=
  balance + allowance - spent

instance : Coe Coins Cents where
  coe coins := { value := 50 * coins.fifties + 20 * coins.twenties + 10 * coins.tens + coins.ones }

def canAfford (wallet : Coins) (price : Cents) : Bool :=
  (wallet : Cents).value >= price.value

def debt (balance : Int) : Nat :=
  (-balance).toNat

end PocketMoney
