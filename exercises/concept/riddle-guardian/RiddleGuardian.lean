namespace RiddleGuardian

/-- Prints a riddle.
   Arguments:
   1. `number`: the number of the riddle
   2. `riddle`: the text of the riddle
-/
def ask (number : Nat) (riddle : String) : IO Unit :=
  sorry --remove this line and implement the function

/-- Reads an answer from the standard input. -/
def readAnswer : IO String :=
  sorry --remove this line and implement the function

/-- Returns whether an answer is right.
   Arguments:
   1. `expected`: the expected answer
   2. `answer`: the answer read with `readAnswer`
-/
def checkAnswer (expected answer : String) : Bool :=
  sorry --remove this line and implement the function

/-- Runs the trial in `riddles`, and returns the score. -/
def runTrial (riddles : List (String × String)) : IO Nat :=
  sorry --remove this line and implement the function

end RiddleGuardian
