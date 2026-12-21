import Std.Data.TreeMap
import Std.Data.TreeSet

namespace MarkerStones

open Std

def addStone (stones : TreeMap Nat String) (paces : Nat) (name : String) : TreeMap Nat String :=
  match stones[paces]? with
  | some first => stones.insert paces s!"{first} or {name}"
  | none => stones.insert paces name

def route (stones : TreeMap Nat String) : String :=
  ", ".intercalate (stones.toList.map (fun (paces, name) => s!"{paces}: {name}"))

def lastPassed (stones : TreeMap Nat String) (paces : Nat) : String :=
  match stones.getEntryLE? paces with
  | some (mark, name) => s!"{name}, {paces - mark} paces back"
  | none => "no stone yet"

def longestStretch (stones : TreeMap Nat String) : Nat :=
  go stones.keys
where
  go (marks : List Nat) : Nat :=
    match marks with
    | a :: b :: rest => max (b - a) (go (b :: rest))
    | _ => 0

def carvedNames (stones : TreeMap Nat String) : List String :=
  (TreeSet.ofList stones.values).toList

end MarkerStones
