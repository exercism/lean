namespace RelicTags

def nextTag : StateM Nat Nat :=
  getModify (· + 1)

def issueTags (count : Nat) : StateM Nat (List Nat) := do
  let mut tags := []
  for _ in 0...count do
    tags := tags ++ [← nextTag]
  return tags

def labelFinds (names : List String) : StateM Nat (List String) :=
  names.mapM (fun name => do
    let tag ← nextTag
    return s!"{name}: {tag}")

def runDay (start : Nat) (names : List String) : List String × Nat :=
  Id.run ((labelFinds names).run start)

end RelicTags
