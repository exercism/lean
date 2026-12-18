namespace ExpeditionJournal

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

def descentCheck (rope load limit : Nat) : Logged Bool := do
  logStep s!"rope: {rope}"
  logStep s!"load: {load}/{limit}"
  let ready := rope >= 1000 && load <= limit
  logStep (if ready then "ready" else "not ready")
  return ready

end ExpeditionJournal
