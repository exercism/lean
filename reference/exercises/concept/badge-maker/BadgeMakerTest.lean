import LeanTest
import BadgeMaker

open LeanTest

def badgeMakerTests : TestSuite :=
  (TestSuite.empty "BadgeMaker")
  |>.addTest "lowercase names" (do
      return assertEqual "Ada LOVELACE" (BadgeMaker.displayName "ada" "lovelace")) (taskId := some 1)
  |>.addTest "capitalized names" (do
      return assertEqual "Grace HOPPER" (BadgeMaker.displayName "Grace" "Hopper")) (taskId := some 1)
  |>.addTest "uppercase names" (do
      return assertEqual "ALAN TURING" (BadgeMaker.displayName "ALAN" "TURING")) (taskId := some 1)
  |>.addTest "a speaker" (do
      return assertEqual "SPEAKER" (BadgeMaker.roleLabel "speaker")) (taskId := some 2)
  |>.addTest "a role with a capital letter" (do
      return assertEqual "ORGANIZER" (BadgeMaker.roleLabel "Organizer")) (taskId := some 2)
  |>.addTest "no role" (do
      return assertEqual "ATTENDEE" (BadgeMaker.roleLabel "")) (taskId := some 2)
  |>.addTest "a speaker's badge" (do
      return assertEqual "#42 Ada LOVELACE - SPEAKER" (BadgeMaker.badgeLine "ada" "lovelace" "speaker" 42)) (taskId := some 3)
  |>.addTest "an attendee's badge" (do
      return assertEqual "#7 Grace HOPPER - ATTENDEE" (BadgeMaker.badgeLine "grace" "hopper" "" 7)) (taskId := some 3)
  |>.addTest "an organizer's badge" (do
      return assertEqual "#100 Alan TURING - ORGANIZER" (BadgeMaker.badgeLine "Alan" "Turing" "organizer" 100)) (taskId := some 3)
  |>.addTest "a short badge line fits" (do
      return assertEqual true (BadgeMaker.fitsOnBadge "ada" "lovelace" "speaker" 42)) (taskId := some 4)
  |>.addTest "a long badge line does not fit" (do
      return assertEqual false (BadgeMaker.fitsOnBadge "alexander" "humboldt" "organizer" 1234)) (taskId := some 4)
  |>.addTest "a line of exactly 30 characters fits" (do
      return assertEqual true (BadgeMaker.fitsOnBadge "edsger" "dijkstra" "speaker" 100)) (taskId := some 4)
  |>.addTest "a line of 31 characters does not fit" (do
      return assertEqual false (BadgeMaker.fitsOnBadge "edsger" "dijkstra" "speaker" 1000)) (taskId := some 4)

def main : IO UInt32 := do
  runTestSuitesWithExitCode [badgeMakerTests]
