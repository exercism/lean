import Std.Data.HashMap

namespace ScrollCatalog

open Std

structure Scroll where
  title : String
  scribe : String
  year : Nat
  -- Add the `deriving` clause here.

instance : ToString Scroll where
  toString scroll :=
    sorry --remove this line and implement the method

/-- Returns the scrolls in `scrolls`, shown as strings, in order. -/
def catalog (scrolls : List Scroll) : List String :=
  sorry --remove this line and implement the function

/-- Returns whether two scrolls have the same title and scribe, ignoring case.
   Arguments:
   1. `a`: the first scroll
   2. `b`: the second scroll
-/
def sameScroll (a b : Scroll) : Bool :=
  sorry --remove this line and implement the function

/-- Returns the scroll with the most copies in `scrolls`, if there is one. -/
def mostCopies (scrolls : List Scroll) : Option Scroll :=
  sorry --remove this line and implement the function

end ScrollCatalog
