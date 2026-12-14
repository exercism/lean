namespace PocketMoney

structure Cents where
  value : Nat
  deriving Repr, BEq

structure Coins where
  quarters : Nat
  dimes : Nat
  nickels : Nat
  pennies : Nat
  deriving Repr, BEq

def balanceAfter (balance : Int) (allowance spent : Nat) : Int :=
  balance + allowance - spent

instance : Coe Coins Cents where
  coe coins := { value := 25 * coins.quarters + 10 * coins.dimes + 5 * coins.nickels + coins.pennies }

def canAfford (wallet : Coins) (price : Cents) : Bool :=
  (wallet : Cents).value >= price.value

def debt (balance : Int) : Nat :=
  (-balance).toNat

end PocketMoney
