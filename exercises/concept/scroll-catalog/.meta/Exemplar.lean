import Std.Data.HashMap

namespace ScrollCatalog

open Std

structure Scroll where
  title : String
  scribe : String
  year : Nat
  deriving Repr, BEq, Hashable, Ord

instance : ToString Scroll where
  toString scroll := s!"{scroll.title} by {scroll.scribe} ({scroll.year})"

def catalog (scrolls : List Scroll) : List String :=
  scrolls
    |>.mergeSort (fun a b => compare a b != .gt)
    |>.map toString

def sameScroll (a b : Scroll) : Bool :=
  a.title.toLower == b.title.toLower && a.scribe.toLower == b.scribe.toLower

def mostCopies (scrolls : List Scroll) : Option Scroll :=
  let counts : HashMap Scroll Nat :=
    scrolls.foldl (fun counts scroll => counts.insert scroll (counts.getD scroll 0 + 1)) {}
  let sorted := scrolls.mergeSort (fun a b => compare a b != .gt)
  sorted.foldl
    (fun best scroll =>
      match best with
      | none => some scroll
      | some b => if counts.getD scroll 0 > counts.getD b 0 then some scroll else best)
    none

end ScrollCatalog
