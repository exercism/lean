namespace QuizMaster

def ask (number : Nat) (question : String) : IO Unit :=
  IO.println s!"{number}. {question}"

def readAnswer : IO String := do
  let line ← (← IO.getStdin).getLine
  return line.trimAscii.copy.toLower

def checkAnswer (expected answer : String) : Bool :=
  expected.toLower == answer

def runQuiz (questions : List (String × String)) : IO Nat := do
  let mut score := 0
  let mut number := 1
  for (question, answer) in questions do
    ask number question
    let reply ← readAnswer
    if checkAnswer answer reply then
      IO.println "Correct!"
      score := score + 1
    else
      IO.println s!"Wrong, the answer was {answer}."
    number := number + 1
  IO.println s!"You scored {score} out of {questions.length}."
  return score

end QuizMaster
