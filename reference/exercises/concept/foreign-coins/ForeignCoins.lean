namespace ForeignCoins

structure Coppers where
  value : Nat
  deriving Repr, BEq

structure Coins where
  suns : Nat
  moons : Nat
  stars : Nat
  grains : Nat
  deriving Repr, BEq

-- Define the `Coe Coins Coppers` instance here.

/-- Returns the new balance.
   Arguments:
   1. `balance`: the balance before
   2. `earned`: the coppers earned
   3. `spent`: the coppers spent
-/
def balanceAfter (balance : Int) (earned spent : Nat) : Int :=
  sorry --remove this line and implement the function

/-- Returns whether the coins are worth at least the price.
   Arguments:
   1. `jar`: the coins in the jar
   2. `price`: the price
-/
def canAfford (jar : Coins) (price : Coppers) : Bool :=
  sorry --remove this line and implement the function

/-- Returns how many coppers are owed when `balance` is negative. -/
def debt (balance : Int) : Nat :=
  sorry --remove this line and implement the function

end ForeignCoins
