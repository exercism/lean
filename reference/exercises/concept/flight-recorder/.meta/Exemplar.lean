namespace FlightRecorder

structure Logged (α : Type) where
  value : α
  log : List String
  deriving Repr, BEq

def Logged.pure (x : α) : Logged α :=
  { value := x, log := [] }

def Logged.bind (m : Logged α) (f : α → Logged β) : Logged β :=
  let next := f m.value
  { value := next.value, log := m.log ++ next.log }

instance : Monad Logged where
  pure := Logged.pure
  bind := Logged.bind

def logStep (message : String) : Logged Unit :=
  { value := (), log := [message] }

def flightCheck (fuel passengers seats : Nat) : Logged Bool := do
  logStep s!"fuel: {fuel}"
  logStep s!"passengers: {passengers}/{seats}"
  let ready := fuel >= 1000 && passengers <= seats
  logStep (if ready then "ready" else "not ready")
  return ready

end FlightRecorder
