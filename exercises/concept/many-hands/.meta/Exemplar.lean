import Std

namespace ManyHands

structure Ledger where
  nextTag : Nat
  lines : Nat
  entries : List (Nat × String)
  deriving Repr

def stampTag (stamp : IO.Ref Nat) : IO Nat :=
  stamp.modifyGet fun tag => (tag, tag + 1)

def claim (peg : IO.Ref (Option String)) (name : String) : IO Bool :=
  peg.modifyGet fun owner =>
    match owner with
    | none => (true, some name)
    | some _ => (false, owner)

def enter (ledger : Std.Mutex Ledger) (find : String) : IO (Option Nat) :=
  ledger.atomically do
    let page ← get
    if page.lines == 0 then
      return none
    else
      set { page with
        nextTag := page.nextTag + 1
        lines := page.lines - 1
        entries := page.entries ++ [(page.nextTag, find)] }
      return some page.nextTag

def workShift (ledger : Std.Mutex Ledger) (crew : List (List String)) : IO Nat := do
  let tasks ← crew.mapM fun finds => IO.asTask do
    let mut tagged := 0
    for find in finds do
      if (← enter ledger find).isSome then
        tagged := tagged + 1
    return tagged
  let mut total := 0
  for task in tasks do
    total := total + (← IO.ofExcept (← IO.wait task))
  return total

end ManyHands
