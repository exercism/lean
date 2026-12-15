namespace FlightRecorder

structure Logged (α : Type) where
  value : α
  log : List String
  deriving Repr, BEq

/-- Returns `x` with an empty log. -/
def Logged.pure (x : α) : Logged α :=
  sorry --remove this line and implement the function

/-- Returns the result of `f` on the value of `m`, with both logs.
   Arguments:
   1. `m`: the first logged value
   2. `f`: the function that computes the next logged value
-/
def Logged.bind (m : Logged α) (f : α → Logged β) : Logged β :=
  sorry --remove this line and implement the function

-- Define the `Monad` instance for `Logged` here.

/-- Returns a logged value whose log is `message`. -/
def logStep (message : String) : Logged Unit :=
  sorry --remove this line and implement the function

/-- Runs the pre-flight check, and returns whether the plane is ready.
   Arguments:
   1. `fuel`: the fuel in the tanks, in liters
   2. `passengers`: the number of passengers on board
   3. `seats`: the number of seats
-/
def flightCheck (fuel passengers seats : Nat) : Logged Bool :=
  sorry --remove this line and implement the function

end FlightRecorder
