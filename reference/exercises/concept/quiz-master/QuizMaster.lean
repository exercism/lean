namespace QuizMaster

/-- Prints a question.
   Arguments:
   1. `number`: the number of the question
   2. `question`: the text of the question
-/
def ask (number : Nat) (question : String) : IO Unit :=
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

/-- Runs the quiz in `questions`, and returns the score. -/
def runQuiz (questions : List (String × String)) : IO Nat :=
  sorry --remove this line and implement the function

end QuizMaster
