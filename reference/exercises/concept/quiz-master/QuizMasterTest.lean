import LeanTest
import QuizMaster

open LeanTest

/-- Runs `action` with `input` as the standard input, and returns what it printed and its result. -/
def runWith (input : String) (action : IO α) : IO (String × α) := do
  let buffer ← IO.mkRef { data := input.toUTF8 }
  IO.FS.withIsolatedStreams (IO.withStdin (IO.FS.Stream.ofBuffer buffer) action)

def quizMasterTests : TestSuite :=
  (TestSuite.empty "QuizMaster")
  |>.addTest "the first question" (do
      return assertEqual "1. What is 2 + 2\n" ((← runWith "" (QuizMaster.ask 1 "What is 2 + 2")).1)) (taskId := some 1)
  |>.addTest "another question" (do
      return assertEqual "7. How many legs does a spider have\n" ((← runWith "" (QuizMaster.ask 7 "How many legs does a spider have")).1)) (taskId := some 1)
  |>.addTest "an answer with spaces and capitals" (do
      return assertEqual "paris" ((← runWith "  Paris \n" (QuizMaster.readAnswer)).2)) (taskId := some 2)
  |>.addTest "a number" (do
      return assertEqual "4" ((← runWith "4\n" (QuizMaster.readAnswer)).2)) (taskId := some 2)
  |>.addTest "no input" (do
      return assertEqual "" ((← runWith "" (QuizMaster.readAnswer)).2)) (taskId := some 2)
  |>.addTest "only the first line" (do
      return assertEqual "lyon" ((← runWith "Lyon\nParis\n" (QuizMaster.readAnswer)).2)) (taskId := some 2)
  |>.addTest "reading prints nothing" (do
      return assertEqual "" ((← runWith "Paris\n" (QuizMaster.readAnswer)).1)) (taskId := some 2)
  |>.addTest "a right answer" (do
      return assertEqual true (QuizMaster.checkAnswer "Paris" "paris")) (taskId := some 3)
  |>.addTest "a wrong answer" (do
      return assertEqual false (QuizMaster.checkAnswer "Paris" "lyon")) (taskId := some 3)
  |>.addTest "checking a number" (do
      return assertEqual true (QuizMaster.checkAnswer "4" "4")) (taskId := some 3)
  |>.addTest "one right and one wrong answer" (do
      return assertEqual (("1. What is 2 + 2\nCorrect!\n2. What is the capital of France\nWrong, the answer was Paris.\nYou scored 1 out of 2.\n", 1)) ((← runWith "4\nLyon\n" (QuizMaster.runQuiz [("What is 2 + 2", "4"), ("What is the capital of France", "Paris")])))) (taskId := some 4)
  |>.addTest "all answers right" (do
      return assertEqual (("1. What is the capital of France\nCorrect!\n2. How many legs does a spider have\nCorrect!\nYou scored 2 out of 2.\n", 2)) ((← runWith " PARIS\nEIGHT\n" (QuizMaster.runQuiz [("What is the capital of France", "Paris"), ("How many legs does a spider have", "eight")])))) (taskId := some 4)
  |>.addTest "no questions" (do
      return assertEqual (("You scored 0 out of 0.\n", 0)) ((← runWith "" (QuizMaster.runQuiz [])))) (taskId := some 4)
  |>.addTest "no more input" (do
      return assertEqual (("1. What is 2 + 2\nWrong, the answer was 4.\nYou scored 0 out of 1.\n", 0)) ((← runWith "" (QuizMaster.runQuiz [("What is 2 + 2", "4")])))) (taskId := some 4)

def main : IO UInt32 := do
  runTestSuitesWithExitCode [quizMasterTests]
