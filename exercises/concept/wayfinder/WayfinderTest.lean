import LeanTest
import Wayfinder

open LeanTest

def wayfinderTests : TestSuite :=
  (TestSuite.empty "Wayfinder")
  |>.addTest "three strokes" (do
      return assertEqual (some 3) (Wayfinder.tally "|||")) (taskId := some 1)
  |>.addTest "one stroke" (do
      return assertEqual (some 1) (Wayfinder.tally "|")) (taskId := some 1)
  |>.addTest "twelve strokes" (do
      return assertEqual (some 12) (Wayfinder.tally "||||||||||||")) (taskId := some 1)
  |>.addTest "an empty mark is not a tally" (do
      return assertEqual (none : Option Nat) (Wayfinder.tally "")) (taskId := some 1)
  |>.addTest "another symbol at the end" (do
      return assertEqual (none : Option Nat) (Wayfinder.tally "||-")) (taskId := some 1)
  |>.addTest "another symbol at the start" (do
      return assertEqual (none : Option Nat) (Wayfinder.tally "x||")) (taskId := some 1)
  |>.addTest "strokes with a space between them" (do
      return assertEqual (none : Option Nat) (Wayfinder.tally "|| |")) (taskId := some 1)
  |>.addTest "digits are not a tally" (do
      return assertEqual (none : Option Nat) (Wayfinder.tally "3")) (taskId := some 1)
  |>.addTest "a mark in digits" (do
      return assertEqual (some 12) (Wayfinder.readMark [("Lamp Hall", 7), ("Echo Gallery", 19), ("Sump", 31)] "12")) (taskId := some 2)
  |>.addTest "a mark in digits with no list" (do
      return assertEqual (some 40) (Wayfinder.readMark [] "40")) (taskId := some 2)
  |>.addTest "a tally" (do
      return assertEqual (some 4) (Wayfinder.readMark [("Lamp Hall", 7), ("Echo Gallery", 19), ("Sump", 31)] "||||")) (taskId := some 2)
  |>.addTest "a name of the list" (do
      return assertEqual (some 7) (Wayfinder.readMark [("Lamp Hall", 7), ("Echo Gallery", 19), ("Sump", 31)] "Lamp Hall")) (taskId := some 2)
  |>.addTest "the last name of the list" (do
      return assertEqual (some 31) (Wayfinder.readMark [("Lamp Hall", 7), ("Echo Gallery", 19), ("Sump", 31)] "Sump")) (taskId := some 2)
  |>.addTest "a part of a name" (do
      return assertEqual (none : Option Nat) (Wayfinder.readMark [("Lamp Hall", 7), ("Echo Gallery", 19), ("Sump", 31)] "Lamp")) (taskId := some 2)
  |>.addTest "a name that the list does not have" (do
      return assertEqual (none : Option Nat) (Wayfinder.readMark [("Lamp Hall", 7), ("Echo Gallery", 19), ("Sump", 31)] "Deep Gate")) (taskId := some 2)
  |>.addTest "an empty mark" (do
      return assertEqual (none : Option Nat) (Wayfinder.readMark [("Lamp Hall", 7), ("Echo Gallery", 19), ("Sump", 31)] "")) (taskId := some 2)
  |>.addTest "a name with no list" (do
      return assertEqual (none : Option Nat) (Wayfinder.readMark [] "Lamp Hall")) (taskId := some 2)
  |>.addTest "digits win over a name" (do
      return assertEqual (some 7) (Wayfinder.readMark [("7", 70)] "7")) (taskId := some 2)
  |>.addTest "a tally wins over a name" (do
      return assertEqual (some 2) (Wayfinder.readMark [("||", 9)] "||")) (taskId := some 2)
  |>.addTest "the first of two equal names" (do
      return assertEqual (some 31) (Wayfinder.readMark [("Sump", 31), ("Sump", 32)] "Sump")) (taskId := some 2)
  |>.addTest "failure has no reasons" (do
      return assertEqual (.blocked [] : Wayfinder.Way Nat) ((failure : Wayfinder.Way Nat))) (taskId := some 3)
  |>.addTest "the first way is clear" (do
      return assertEqual (.clear 1 : Wayfinder.Way Nat) ((Wayfinder.Way.clear 1 : Wayfinder.Way Nat) <|> (Wayfinder.Way.clear 2 : Wayfinder.Way Nat))) (taskId := some 3)
  |>.addTest "the first way is clear and the second is blocked" (do
      return assertEqual (.clear 1 : Wayfinder.Way Nat) ((Wayfinder.Way.clear 1 : Wayfinder.Way Nat) <|> (Wayfinder.Way.blocked ["b"] : Wayfinder.Way Nat))) (taskId := some 3)
  |>.addTest "only the second way is clear" (do
      return assertEqual (.clear 2 : Wayfinder.Way Nat) ((Wayfinder.Way.blocked ["a"] : Wayfinder.Way Nat) <|> (Wayfinder.Way.clear 2 : Wayfinder.Way Nat))) (taskId := some 3)
  |>.addTest "both ways are blocked" (do
      return assertEqual (.blocked ["a", "b", "c"] : Wayfinder.Way Nat) ((Wayfinder.Way.blocked ["a", "b"] : Wayfinder.Way Nat) <|> (Wayfinder.Way.blocked ["c"] : Wayfinder.Way Nat))) (taskId := some 3)
  |>.addTest "failure before a clear way" (do
      return assertEqual (.clear 2 : Wayfinder.Way Nat) (failure <|> (Wayfinder.Way.clear 2 : Wayfinder.Way Nat))) (taskId := some 3)
  |>.addTest "failure adds no reason" (do
      return assertEqual (.blocked ["a"] : Wayfinder.Way Nat) ((Wayfinder.Way.blocked ["a"] : Wayfinder.Way Nat) <|> failure)) (taskId := some 3)
  |>.addTest "three ways that are blocked" (do
      return assertEqual (.blocked ["a", "b", "c"] : Wayfinder.Way Nat) ((Wayfinder.Way.blocked ["a"] : Wayfinder.Way Nat) <|> (Wayfinder.Way.blocked ["b"] : Wayfinder.Way Nat) <|> (Wayfinder.Way.blocked ["c"] : Wayfinder.Way Nat))) (taskId := some 3)
  |>.addTest "the stair or else the ladder" (do
      return assertEqual (.clear "ladder" : Wayfinder.Way String) (Wayfinder.stair 30 <|> Wayfinder.ladder 90)) (taskId := some 3)
  |>.addTest "a guard that holds" (do
      return assertEqual (.clear 5 : Wayfinder.Way Nat) ((do guard (1 < 2); return 5 : Wayfinder.Way Nat))) (taskId := some 3)
  |>.addTest "a guard that does not hold" (do
      return assertEqual (.blocked [] : Wayfinder.Way Nat) ((do guard (2 < 1); return 5 : Wayfinder.Way Nat))) (taskId := some 3)
  |>.addTest "the stair is clear" (do
      return assertEqual (.clear "take the stair" : Wayfinder.Way String) (Wayfinder.wayDown 0 90 50)) (taskId := some 4)
  |>.addTest "the stair is clear at twelve steps" (do
      return assertEqual (.clear "take the stair" : Wayfinder.Way String) (Wayfinder.wayDown 12 400 0)) (taskId := some 4)
  |>.addTest "the ladder is the first clear way" (do
      return assertEqual (.clear "take the ladder" : Wayfinder.Way String) (Wayfinder.wayDown 30 90 50)) (taskId := some 4)
  |>.addTest "the ladder holds 150 stone" (do
      return assertEqual (.clear "take the ladder" : Wayfinder.Way String) (Wayfinder.wayDown 13 150 0)) (taskId := some 4)
  |>.addTest "only the chute is clear" (do
      return assertEqual (.clear "take the chute" : Wayfinder.Way String) (Wayfinder.wayDown 30 200 40)) (taskId := some 4)
  |>.addTest "no way is clear" (do
      return assertEqual (.blocked ["the stair is 30 steps under water", "the ladder will not hold 200 stone", "the chute takes more than 10 fathoms of rope"] : Wayfinder.Way String) (Wayfinder.wayDown 30 200 10)) (taskId := some 4)
  |>.addTest "no way is clear by a hair" (do
      return assertEqual (.blocked ["the stair is 13 steps under water", "the ladder will not hold 151 stone", "the chute takes more than 39 fathoms of rope"] : Wayfinder.Way String) (Wayfinder.wayDown 13 151 39)) (taskId := some 4)
  |>.addTest "the first option that holds a value" (do
      return assertEqual (some 3) (Wayfinder.firstOf [none, some 3, some 4])) (taskId := some 5)
  |>.addTest "options that are all empty" (do
      return assertEqual (none : Option Nat) (Wayfinder.firstOf [none, none, none])) (taskId := some 5)
  |>.addTest "no options at all" (do
      return assertEqual (none : Option Nat) ((Wayfinder.firstOf [] : Option Nat))) (taskId := some 5)
  |>.addTest "a single option" (do
      return assertEqual (some "rope") (Wayfinder.firstOf [some "rope"])) (taskId := some 5)
  |>.addTest "the first way that is clear" (do
      return assertEqual (.clear "chute" : Wayfinder.Way String) (Wayfinder.firstOf [Wayfinder.stair 30, Wayfinder.ladder 200, Wayfinder.chute 50])) (taskId := some 5)
  |>.addTest "ways that are all blocked" (do
      return assertEqual (.blocked ["the stair is 30 steps under water", "the ladder will not hold 200 stone", "the chute takes more than 10 fathoms of rope", "the stair is 14 steps under water"] : Wayfinder.Way String) (Wayfinder.firstOf [Wayfinder.stair 30, Wayfinder.ladder 200, Wayfinder.chute 10, Wayfinder.stair 14])) (taskId := some 5)
  |>.addTest "no ways at all" (do
      return assertEqual (.blocked [] : Wayfinder.Way String) ((Wayfinder.firstOf [] : Wayfinder.Way String))) (taskId := some 5)
  |>.addTest "a way that is clear before one that is blocked" (do
      return assertEqual (.clear "ladder" : Wayfinder.Way String) (Wayfinder.firstOf [Wayfinder.ladder 20, Wayfinder.stair 99])) (taskId := some 5)

def main : IO UInt32 := do
  runTestSuitesWithExitCode [wayfinderTests]
