import LeanTest
import CipherWheel

open LeanTest

def cipherWheelTests : TestSuite :=
  (TestSuite.empty "CipherWheel")
  |>.addTest "the first letter" (do
      return assertEqual 0 (CipherWheel.alphabetIndex ('a'))) (taskId := some 1)
  |>.addTest "a lowercase letter" (do
      return assertEqual 4 (CipherWheel.alphabetIndex ('e'))) (taskId := some 1)
  |>.addTest "the last letter" (do
      return assertEqual 25 (CipherWheel.alphabetIndex ('z'))) (taskId := some 1)
  |>.addTest "an uppercase letter" (do
      return assertEqual 2 (CipherWheel.alphabetIndex ('C'))) (taskId := some 1)
  |>.addTest "position zero" (do
      return assertEqual ('a') (CipherWheel.letterAt 0)) (taskId := some 2)
  |>.addTest "the last position" (do
      return assertEqual ('z') (CipherWheel.letterAt 25)) (taskId := some 2)
  |>.addTest "wrapping around once" (do
      return assertEqual ('b') (CipherWheel.letterAt 27)) (taskId := some 2)
  |>.addTest "wrapping around twice" (do
      return assertEqual ('d') (CipherWheel.letterAt 55)) (taskId := some 2)
  |>.addTest "shifting without wrapping" (do
      return assertEqual ('d') (CipherWheel.shiftLetter ('a') 3)) (taskId := some 3)
  |>.addTest "shifting past z" (do
      return assertEqual ('b') (CipherWheel.shiftLetter ('y') 3)) (taskId := some 3)
  |>.addTest "shifting an uppercase letter gives a lowercase one" (do
      return assertEqual ('n') (CipherWheel.shiftLetter ('M') 1)) (taskId := some 3)
  |>.addTest "shifting by a full turn" (do
      return assertEqual ('k') (CipherWheel.shiftLetter ('k') 26)) (taskId := some 3)
  |>.addTest "encoding a lowercase letter" (do
      return assertEqual ('d') (CipherWheel.encode ('a') 3)) (taskId := some 4)
  |>.addTest "encoding an uppercase letter" (do
      return assertEqual ('B') (CipherWheel.encode ('Y') 3)) (taskId := some 4)
  |>.addTest "punctuation is unchanged" (do
      return assertEqual ('!') (CipherWheel.encode ('!') 3)) (taskId := some 4)
  |>.addTest "digits are unchanged" (do
      return assertEqual ('7') (CipherWheel.encode ('7') 5)) (taskId := some 4)
  |>.addTest "spaces are unchanged" (do
      return assertEqual (' ') (CipherWheel.encode (' ') 5)) (taskId := some 4)

def main : IO UInt32 := do
  runTestSuitesWithExitCode [cipherWheelTests]
