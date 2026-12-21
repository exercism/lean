import Std

namespace ManyHands

structure Ledger where
  nextTag : Nat
  lines : Nat
  entries : List (Nat × String)
  deriving Repr

/-- Returns the number of the next tag, and moves the stamp on by one. -/
def stampTag (stamp : IO.Ref Nat) : IO Nat :=
  sorry --remove this line and implement the function

/-- Claims a row of shelves, and returns whether the row was free.
   Arguments:
   1. `peg`: the name of the one who works on the row, or `none`
   2. `name`: the name of the one who claims the row
-/
def claim (peg : IO.Ref (Option String)) (name : String) : IO Bool :=
  sorry --remove this line and implement the function

/-- Enters a find in the ledger, and returns its tag, or `none` if the ledger is full.
   Arguments:
   1. `ledger`: the ledger
   2. `find`: the name of the find
-/
def enter (ledger : Std.Mutex Ledger) (find : String) : IO (Option Nat) :=
  sorry --remove this line and implement the function

/-- Lets every member of the crew enter their finds at the same time, and returns how many finds got a tag.
   Arguments:
   1. `ledger`: the ledger
   2. `crew`: the finds of every member
-/
def workShift (ledger : Std.Mutex Ledger) (crew : List (List String)) : IO Nat :=
  sorry --remove this line and implement the function

end ManyHands
