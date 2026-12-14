namespace QuizMaster

/- Prints a question.
   Arguments:
   1. `number`: the number of the question
   2. `question`: the text of the question
-/
def ask (number : Nat) (question : String) : IO Unit :=
  sorry -- replace `sorry` with your implementation

/- Reads an answer from the standard input. -/
def readAnswer : IO String :=
  sorry -- replace `sorry` with your implementation

/- Returns whether an answer is right.
   Arguments:
   1. `expected`: the expected answer
   2. `answer`: the answer read with `readAnswer`
-/
def checkAnswer (expected answer : String) : Bool :=
  sorry -- replace `sorry` with your implementation

/- Runs the quiz in `questions`, and returns the score. -/
def runQuiz (questions : List (String × String)) : IO Nat :=
  sorry -- replace `sorry` with your implementation

end QuizMaster
