namespace UniversalRemote

class Device (α : Type) where
  label : α → String
  powerUsage : α → Nat

structure TV where
  brand : String
  inches : Nat
  on : Bool
  deriving Repr

structure Speaker where
  room : String
  volume : Nat
  deriving Repr

-- Define the `Device` instance for `TV` here.

-- Define the `Device` instance for `Speaker` here.

/-- Returns how many watts all `devices` use together. -/
def totalPower [Device α] (devices : List α) : Nat :=
  sorry --remove this line and implement the function

/-- Returns the status line of `device`. -/
def statusLine [Device α] (device : α) : String :=
  sorry --remove this line and implement the function

/-- Returns the label of the device in `devices` that uses the most power, if there is one. -/
def mostPower [Device α] (devices : List α) : Option String :=
  sorry --remove this line and implement the function

end UniversalRemote
