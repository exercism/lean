namespace SearchParty

def survey (gallery : List String) : Task Nat :=
  Task.spawn fun _ => (gallery.filter (· != "empty")).length

def surveyAll (galleries : List (List String)) : List Nat :=
  let tasks := galleries.map survey
  tasks.map Task.get

def report (searcher : String) (count : Task Nat) : Task String :=
  count.map fun finds => s!"{searcher} found {finds}"

def muster (searchers : List (IO String)) : IO (List String) := do
  let tasks ← searchers.mapM fun searcher => IO.asTask searcher
  tasks.mapM fun task => do
    match ← IO.wait task with
    | .ok word => return word
    | .error e => return s!"lost: {e}"

def stragglers (crew : List (String × Task α)) : IO (List String) := do
  let mut names := []
  for (name, task) in crew do
    if !(← IO.hasFinished task) then
      names := names ++ [name]
  return names

end SearchParty
