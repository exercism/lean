namespace ExpeditionJournal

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

/-- Runs the check before the descent, and returns whether the hoist is ready.
   Arguments:
   1. `rope`: the length of the rope, in feet
   2. `load`: the load in the hoist, in stone
   3. `limit`: the load that the hoist can bear, in stone
-/
def descentCheck (rope load limit : Nat) : Logged Bool :=
  sorry --remove this line and implement the function

end ExpeditionJournal
