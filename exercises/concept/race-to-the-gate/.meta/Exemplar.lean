namespace RaceToTheGate

structure Runner where
  name : String
  time : Nat
  deriving Repr

def compareRunners (a b : Runner) : Ordering :=
  (compare a.time b.time).then (compare a.name b.name)

def podium (times : List Nat) : List Nat :=
  times.mergeSort.take 3

def rankRunners (runners : List Runner) : List String :=
  runners
    |>.mergeSort (fun a b => compareRunners a b != .gt)
    |>.map (·.name)

def place (runners : List Runner) (name : String) : Option Nat :=
  ((rankRunners runners).idxOf? name).map (· + 1)

end RaceToTheGate
