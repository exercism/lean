import LeanTest
import RiddleGuardian

open LeanTest

/-- Runs `action` with `input` as the standard input, and returns what it printed and its result. -/
def runWith (input : String) (action : IO α) : IO (String × α) := do
  let buffer ← IO.mkRef { data := input.toUTF8 }
  IO.FS.withIsolatedStreams (IO.withStdin (IO.FS.Stream.ofBuffer buffer) action)

def riddleGuardianTests : TestSuite :=
  (TestSuite.empty "RiddleGuardian")
  |>.addTest "the first riddle" (do
      return assertEqual "1. What is 2 + 2\n" ((← runWith "" (RiddleGuardian.ask 1 "What is 2 + 2")).1)) (taskId := some 1)
  |>.addTest "another riddle" (do
      return assertEqual "7. How many legs does a spider have\n" ((← runWith "" (RiddleGuardian.ask 7 "How many legs does a spider have")).1)) (taskId := some 1)
  |>.addTest "an answer with spaces and capitals" (do
      return assertEqual "clock" ((← runWith "  Clock \n" (RiddleGuardian.readAnswer)).2)) (taskId := some 2)
  |>.addTest "a number" (do
      return assertEqual "4" ((← runWith "4\n" (RiddleGuardian.readAnswer)).2)) (taskId := some 2)
  |>.addTest "no input" (do
      return assertEqual "" ((← runWith "" (RiddleGuardian.readAnswer)).2)) (taskId := some 2)
  |>.addTest "only the first line" (do
      return assertEqual "glove" ((← runWith "Glove\nClock\n" (RiddleGuardian.readAnswer)).2)) (taskId := some 2)
  |>.addTest "reading prints nothing" (do
      return assertEqual "" ((← runWith "Clock\n" (RiddleGuardian.readAnswer)).1)) (taskId := some 2)
  |>.addTest "a right answer" (do
      return assertEqual true (RiddleGuardian.checkAnswer "Clock" "clock")) (taskId := some 3)
  |>.addTest "a wrong answer" (do
      return assertEqual false (RiddleGuardian.checkAnswer "Clock" "glove")) (taskId := some 3)
  |>.addTest "checking a number" (do
      return assertEqual true (RiddleGuardian.checkAnswer "4" "4")) (taskId := some 3)
  |>.addTest "one right and one wrong answer" (do
      return assertEqual (("1. What is 2 + 2\nCorrect!\n2. What has hands but cannot clap\nWrong, the answer was Clock.\nYou scored 1 out of 2.\n", 1)) ((← runWith "4\nGlove\n" (RiddleGuardian.runTrial [("What is 2 + 2", "4"), ("What has hands but cannot clap", "Clock")])))) (taskId := some 4)
  |>.addTest "all answers right" (do
      return assertEqual (("1. What has hands but cannot clap\nCorrect!\n2. How many legs does a spider have\nCorrect!\nYou scored 2 out of 2.\n", 2)) ((← runWith " CLOCK\nEIGHT\n" (RiddleGuardian.runTrial [("What has hands but cannot clap", "Clock"), ("How many legs does a spider have", "eight")])))) (taskId := some 4)
  |>.addTest "no riddles" (do
      return assertEqual (("You scored 0 out of 0.\n", 0)) ((← runWith "" (RiddleGuardian.runTrial [])))) (taskId := some 4)
  |>.addTest "no more input" (do
      return assertEqual (("1. What is 2 + 2\nWrong, the answer was 4.\nYou scored 0 out of 1.\n", 0)) ((← runWith "" (RiddleGuardian.runTrial [("What is 2 + 2", "4")])))) (taskId := some 4)

def main : IO UInt32 := do
  runTestSuitesWithExitCode [riddleGuardianTests]
