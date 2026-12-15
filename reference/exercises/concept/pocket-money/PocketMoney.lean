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

/-- Returns the new balance.
   Arguments:
   1. `balance`: the balance before
   2. `allowance`: the allowance received
   3. `spent`: the money spent
-/
def balanceAfter (balance : Int) (allowance spent : Nat) : Int :=
  sorry --remove this line and implement the function

-- Define the `Coe Coins Cents` instance here.

/-- Returns whether the coins are worth at least the price.
   Arguments:
   1. `wallet`: the coins in the jar
   2. `price`: the price
-/
def canAfford (wallet : Coins) (price : Cents) : Bool :=
  sorry --remove this line and implement the function

/-- Returns how many cents are owed when `balance` is negative. -/
def debt (balance : Int) : Nat :=
  sorry --remove this line and implement the function

end PocketMoney
