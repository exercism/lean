import LeanTest
import CaptainsLog

open LeanTest

def captainsLogTests : TestSuite :=
  (TestSuite.empty "CaptainsLog")
  |>.addTest "a loss" (do
      return assertEqual "LOSS" (CaptainsLog.kind "LOSS: candles spoiled 28")) (taskId := some 1)
  |>.addTest "spaces and lower case" (do
      return assertEqual "DANGER" (CaptainsLog.kind "  danger : loose rock")) (taskId := some 1)
  |>.addTest "mixed case" (do
      return assertEqual "CAMP" (CaptainsLog.kind "Camp:ok")) (taskId := some 1)
  |>.addTest "a colon in the note" (do
      return assertEqual "RUMOR" (CaptainsLog.kind "rumor: lights at 10:15")) (taskId := some 1)
  |>.addTest "the note of a loss" (do
      return assertEqual "candles spoiled 28" (CaptainsLog.note "LOSS: candles spoiled 28")) (taskId := some 2)
  |>.addTest "the note keeps its colons" (do
      return assertEqual "set out at 12:30" (CaptainsLog.note "camp:  set out at 12:30 ")) (taskId := some 2)
  |>.addTest "no space after the colon" (do
      return assertEqual "ok" (CaptainsLog.note "Camp:ok")) (taskId := some 2)
  |>.addTest "an empty note" (do
      return assertEqual "" (CaptainsLog.note "DANGER:   ")) (taskId := some 2)
  |>.addTest "an amount" (do
      return assertEqual (some 28) (CaptainsLog.amount "LOSS: candles spoiled 28")) (taskId := some 3)
  |>.addTest "no amount" (do
      return assertEqual ((none : Option Nat)) (CaptainsLog.amount "CAMP: all quiet")) (taskId := some 3)
  |>.addTest "a number that is not at the end" (do
      return assertEqual ((none : Option Nat)) (CaptainsLog.amount "LOSS: 3 lamps failed")) (taskId := some 3)
  |>.addTest "an amount and extra spaces" (do
      return assertEqual (some 504) (CaptainsLog.amount "loss :  coins 504  ")) (taskId := some 3)
  |>.addTest "no amount in an empty note" (do
      return assertEqual ((none : Option Nat)) (CaptainsLog.amount "DANGER:")) (taskId := some 3)
  |>.addTest "rewriting a loss" (do
      return assertEqual "candles spoiled 28 (loss)" (CaptainsLog.reformat "LOSS: candles spoiled 28")) (taskId := some 4)
  |>.addTest "a messy danger entry" (do
      return assertEqual "loose rock (danger)" (CaptainsLog.reformat " Danger :loose rock  ")) (taskId := some 4)
  |>.addTest "rewriting a note with a colon" (do
      return assertEqual "set out at 12:30 (camp)" (CaptainsLog.reformat "CAMP: set out at 12:30")) (taskId := some 4)
  |>.addTest "hiding an amount" (do
      return assertEqual "LOSS: candles spoiled ##" (CaptainsLog.hideNumbers "LOSS: candles spoiled 28")) (taskId := some 5)
  |>.addTest "no digits" (do
      return assertEqual "CAMP: all quiet" (CaptainsLog.hideNumbers "CAMP: all quiet")) (taskId := some 5)
  |>.addTest "a time" (do
      return assertEqual "CAMP: set out at ##:##" (CaptainsLog.hideNumbers "CAMP: set out at 12:30")) (taskId := some 5)

def main : IO UInt32 := do
  runTestSuitesWithExitCode [captainsLogTests]
