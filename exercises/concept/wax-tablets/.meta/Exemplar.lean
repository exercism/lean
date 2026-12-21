namespace WaxTablets

def tabletPath (rack : System.FilePath) (visitor : String) : System.FilePath :=
  rack / (visitor.toLower ++ ".txt")

def attempts (rack : System.FilePath) (visitor : String) : IO (List String) := do
  let path := tabletPath rack visitor
  if ← path.pathExists then
    return (← IO.FS.lines path).toList
  else
    return []

def record (rack : System.FilePath) (visitor code : String) : IO Unit :=
  IO.FS.withFile (tabletPath rack visitor) .append fun handle =>
    handle.putStrLn code

def visitors (rack : System.FilePath) : IO (List String) := do
  let mut names := []
  for entry in ← rack.readDir do
    if entry.path.extension == some "txt" then
      if let some name := entry.path.fileStem then
        names := name :: names
  return names

def wipe (rack : System.FilePath) (visitor : String) : IO Nat := do
  let path := tabletPath rack visitor
  if !(← path.pathExists) then
    throw (IO.userError s!"no tablet for {visitor}")
  let count := (← IO.FS.lines path).size
  IO.FS.removeFile path
  return count

end WaxTablets
