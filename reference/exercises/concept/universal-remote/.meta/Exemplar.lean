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

instance : Device TV where
  label tv := tv.brand ++ " TV"
  powerUsage tv := if tv.on then 2 * tv.inches else 1

instance : Device Speaker where
  label speaker := speaker.room ++ " speaker"
  powerUsage speaker := 5 + speaker.volume / 10

def totalPower [Device α] (devices : List α) : Nat :=
  devices.foldl (fun total device => total + Device.powerUsage device) 0

def statusLine [Device α] (device : α) : String :=
  s!"{Device.label device}: {Device.powerUsage device} W"

def mostPower [Device α] (devices : List α) : Option String :=
  match devices with
  | [] => none
  | first :: rest =>
    let best := rest.foldl
      (fun best device => if Device.powerUsage device > Device.powerUsage best then device else best)
      first
    some (Device.label best)

end UniversalRemote
