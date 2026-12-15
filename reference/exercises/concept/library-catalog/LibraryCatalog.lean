import Std.Data.HashMap

namespace LibraryCatalog

open Std

structure Book where
  title : String
  author : String
  year : Nat
  -- Add the `deriving` clause here.

-- Define the `ToString` instance for `Book` here.

/-- Returns the books in `books`, shown as strings, in order. -/
def catalog (books : List Book) : List String :=
  sorry --remove this line and implement the function

/-- Returns whether two books have the same title and author, ignoring case.
   Arguments:
   1. `a`: the first book
   2. `b`: the second book
-/
def sameBook (a b : Book) : Bool :=
  sorry --remove this line and implement the function

/-- Returns the book with the most copies in `books`, if there is one. -/
def mostCopies (books : List Book) : Option Book :=
  sorry --remove this line and implement the function

end LibraryCatalog
