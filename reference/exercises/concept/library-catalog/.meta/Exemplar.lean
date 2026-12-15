import Std.Data.HashMap

namespace LibraryCatalog

open Std

structure Book where
  title : String
  author : String
  year : Nat
  deriving Repr, BEq, Hashable, Ord

instance : ToString Book where
  toString book := s!"{book.title} by {book.author} ({book.year})"

def catalog (books : List Book) : List String :=
  books
    |>.mergeSort (fun a b => compare a b != .gt)
    |>.map toString

def sameBook (a b : Book) : Bool :=
  a.title.toLower == b.title.toLower && a.author.toLower == b.author.toLower

def mostCopies (books : List Book) : Option Book :=
  let counts : HashMap Book Nat :=
    books.foldl (fun counts book => counts.insert book (counts.getD book 0 + 1)) {}
  let sorted := books.mergeSort (fun a b => compare a b != .gt)
  sorted.foldl
    (fun best book =>
      match best with
      | none => some book
      | some b => if counts.getD book 0 > counts.getD b 0 then some book else best)
    none

end LibraryCatalog
