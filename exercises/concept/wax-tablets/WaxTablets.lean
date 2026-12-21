namespace WaxTablets

/-- Returns the path of the tablet of a visitor.
   Arguments:
   1. `rack`: the directory that holds the tablets
   2. `visitor`: the name of the visitor
-/
def tabletPath (rack : System.FilePath) (visitor : String) : System.FilePath :=
  sorry --remove this line and implement the function

/-- Reads the codes that a visitor has tried.
   Arguments:
   1. `rack`: the directory that holds the tablets
   2. `visitor`: the name of the visitor
-/
def attempts (rack : System.FilePath) (visitor : String) : IO (List String) :=
  sorry --remove this line and implement the function

/-- Writes a code at the end of the tablet of a visitor.
   Arguments:
   1. `rack`: the directory that holds the tablets
   2. `visitor`: the name of the visitor
   3. `code`: the code that the visitor tried
-/
def record (rack : System.FilePath) (visitor code : String) : IO Unit :=
  sorry --remove this line and implement the function

/-- Returns the names on the tablets in `rack`. -/
def visitors (rack : System.FilePath) : IO (List String) :=
  sorry --remove this line and implement the function

/-- Removes the tablet of a visitor, and returns the number of codes on it.
   Arguments:
   1. `rack`: the directory that holds the tablets
   2. `visitor`: the name of the visitor
-/
def wipe (rack : System.FilePath) (visitor : String) : IO Nat :=
  sorry --remove this line and implement the function

end WaxTablets
