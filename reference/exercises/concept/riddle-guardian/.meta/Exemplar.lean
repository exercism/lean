namespace RiddleGuardian

def ask (number : Nat) (riddle : String) : IO Unit :=
  IO.println s!"{number}. {riddle}"

def readAnswer : IO String := do
  let line ← (← IO.getStdin).getLine
  return line.trimAscii.copy.toLower

def checkAnswer (expected answer : String) : Bool :=
  expected.toLower == answer

def runTrial (riddles : List (String × String)) : IO Nat := do
  let mut score := 0
  let mut number := 1
  for (riddle, answer) in riddles do
    ask number riddle
    let reply ← readAnswer
    if checkAnswer answer reply then
      IO.println "Correct!"
      score := score + 1
    else
      IO.println s!"Wrong, the answer was {answer}."
    number := number + 1
  IO.println s!"You scored {score} out of {riddles.length}."
  return score

end RiddleGuardian
