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

instance : Coe Coins Coppers where
  coe coins := { value := 50 * coins.suns + 20 * coins.moons + 10 * coins.stars + coins.grains }

def balanceAfter (balance : Int) (earned spent : Nat) : Int :=
  balance + earned - spent

def canAfford (jar : Coins) (price : Coppers) : Bool :=
  (jar : Coppers).value >= price.value

def debt (balance : Int) : Nat :=
  (-balance).toNat

end ForeignCoins
