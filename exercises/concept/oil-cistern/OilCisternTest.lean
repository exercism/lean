import LeanTest
import OilCistern

open LeanTest

def oilCisternTests : TestSuite :=
  (TestSuite.empty "OilCistern")
  |>.addTest "a new cistern is full" (do
      return assertEqual 50 ((← do let cistern ← OilCistern.Cistern.new 50; cistern.level.get))) (taskId := some 1)
  |>.addTest "a new cistern knows its capacity" (do
      return assertEqual 50 ((← do let cistern ← OilCistern.Cistern.new 50; pure cistern.capacity))) (taskId := some 1)
  |>.addTest "two cisterns do not share their oil" (do
      return assertEqual ((3, 8)) ((← do let first ← OilCistern.Cistern.new 50; let second ← OilCistern.Cistern.new 8; first.level.set 3; pure (← first.level.get, ← second.level.get)))) (taskId := some 1)
  |>.addTest "drawing less than there is" (do
      return assertEqual 20 ((← do let cistern ← OilCistern.Cistern.new 50; cistern.draw 20))) (taskId := some 2)
  |>.addTest "the level after a draw" (do
      return assertEqual 30 ((← do let cistern ← OilCistern.Cistern.new 50; let _ ← cistern.draw 20; cistern.level.get))) (taskId := some 2)
  |>.addTest "drawing more than there is" (do
      return assertEqual 10 ((← do let cistern ← OilCistern.Cistern.new 50; let _ ← cistern.draw 20; let _ ← cistern.draw 20; cistern.draw 20))) (taskId := some 2)
  |>.addTest "drawing from a dry cistern" (do
      return assertEqual ((0, 0)) ((← do let cistern ← OilCistern.Cistern.new 5; let _ ← cistern.draw 9; pure (← cistern.draw 1, ← cistern.level.get)))) (taskId := some 2)
  |>.addTest "drawing everything at once" (do
      return assertEqual ((7, 0)) ((← do let cistern ← OilCistern.Cistern.new 7; pure (← cistern.draw 7, ← cistern.level.get)))) (taskId := some 2)
  |>.addTest "refilling after a draw" (do
      return assertEqual 35 ((← do let cistern ← OilCistern.Cistern.new 50; let _ ← cistern.draw 35; cistern.refill))) (taskId := some 3)
  |>.addTest "refilling a full cistern" (do
      return assertEqual 0 ((← do let cistern ← OilCistern.Cistern.new 50; cistern.refill))) (taskId := some 3)
  |>.addTest "the level after a refill" (do
      return assertEqual 50 ((← do let cistern ← OilCistern.Cistern.new 50; let _ ← cistern.draw 35; let _ ← cistern.refill; cistern.level.get))) (taskId := some 3)
  |>.addTest "refilling a dry cistern" (do
      return assertEqual 12 ((← do let cistern ← OilCistern.Cistern.new 12; let _ ← cistern.draw 40; cistern.refill))) (taskId := some 3)
  |>.addTest "the third lamp is skipped" (do
      return assertEqual 3 ((← do let cistern ← OilCistern.Cistern.new 10; OilCistern.fillLamps cistern [4, 4, 4, 2]))) (taskId := some 4)
  |>.addTest "the level after filling lamps" (do
      return assertEqual 0 ((← do let cistern ← OilCistern.Cistern.new 10; let _ ← OilCistern.fillLamps cistern [4, 4, 4, 2]; cistern.level.get))) (taskId := some 4)
  |>.addTest "no lamps" (do
      return assertEqual 0 ((← do let cistern ← OilCistern.Cistern.new 10; OilCistern.fillLamps cistern []))) (taskId := some 4)
  |>.addTest "every lamp is too big" (do
      return assertEqual ((0, 3)) ((← do let cistern ← OilCistern.Cistern.new 3; pure (← OilCistern.fillLamps cistern [4, 5, 6], ← cistern.level.get)))) (taskId := some 4)
  |>.addTest "enough oil for every lamp" (do
      return assertEqual ((3, 15)) ((← do let cistern ← OilCistern.Cistern.new 30; pure (← OilCistern.fillLamps cistern [5, 5, 5], ← cistern.level.get)))) (taskId := some 4)
  |>.addTest "a lamp that takes the last measure" (do
      return assertEqual ((1, 0)) ((← do let cistern ← OilCistern.Cistern.new 6; pure (← OilCistern.fillLamps cistern [7, 6, 1], ← cistern.level.get)))) (taskId := some 4)
  |>.addTest "the third run of a tally" (do
      return assertEqual 3 ((← do let tally ← OilCistern.newTally; let _ ← tally; let _ ← tally; tally))) (taskId := some 5)
  |>.addTest "the first run of a tally" (do
      return assertEqual 1 ((← do let tally ← OilCistern.newTally; tally))) (taskId := some 5)
  |>.addTest "a second tally starts again" (do
      return assertEqual 1 ((← do let tally ← OilCistern.newTally; let _ ← tally; let other ← OilCistern.newTally; other))) (taskId := some 5)
  |>.addTest "two tallies count on their own" (do
      return assertEqual ((3, 2)) ((← do let first ← OilCistern.newTally; let second ← OilCistern.newTally; let _ ← first; let _ ← first; let _ ← second; pure (← first, ← second)))) (taskId := some 5)

def main : IO UInt32 := do
  runTestSuitesWithExitCode [oilCisternTests]
