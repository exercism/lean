import LeanTest
import FreightTrain

open LeanTest

def freightTrainTests : TestSuite :=
  (TestSuite.empty "FreightTrain")
  |>.addTest "a train with two wagons" (do
      return assertEqual 2 (FreightTrain.wagonCount ([⟨"coal", 60, false⟩, ⟨"oil", 80, true⟩] : List FreightTrain.Wagon))) (taskId := some 1)
  |>.addTest "an empty train" (do
      return assertEqual 0 (FreightTrain.wagonCount ([] : List FreightTrain.Wagon))) (taskId := some 1)
  |>.addTest "a long train" (do
      return assertEqual 4 (FreightTrain.wagonCount ([⟨"coal", 60, false⟩, ⟨"oil", 80, true⟩, ⟨"wood", 30, false⟩, ⟨"grain", 45, false⟩] : List FreightTrain.Wagon))) (taskId := some 1)
  |>.addTest "the weight of a train with two wagons" (do
      return assertEqual 140 (FreightTrain.totalWeight ([⟨"coal", 60, false⟩, ⟨"oil", 80, true⟩] : List FreightTrain.Wagon))) (taskId := some 2)
  |>.addTest "the weight of an empty train" (do
      return assertEqual 0 (FreightTrain.totalWeight ([] : List FreightTrain.Wagon))) (taskId := some 2)
  |>.addTest "the weight of a long train" (do
      return assertEqual 215 (FreightTrain.totalWeight ([⟨"coal", 60, false⟩, ⟨"oil", 80, true⟩, ⟨"wood", 30, false⟩, ⟨"grain", 45, false⟩] : List FreightTrain.Wagon))) (taskId := some 2)
  |>.addTest "a train with dangerous cargo" (do
      return assertEqual true (FreightTrain.hasHazard ([⟨"coal", 60, false⟩, ⟨"oil", 80, true⟩] : List FreightTrain.Wagon))) (taskId := some 3)
  |>.addTest "a safe train" (do
      return assertEqual false (FreightTrain.hasHazard ([⟨"coal", 60, false⟩, ⟨"wood", 30, false⟩] : List FreightTrain.Wagon))) (taskId := some 3)
  |>.addTest "no hazard on an empty train" (do
      return assertEqual false (FreightTrain.hasHazard ([] : List FreightTrain.Wagon))) (taskId := some 3)
  |>.addTest "the heaviest wagon in the middle" (do
      return assertEqual (some 80) (FreightTrain.heaviest ([⟨"coal", 60, false⟩, ⟨"oil", 80, true⟩, ⟨"wood", 30, false⟩] : List FreightTrain.Wagon))) (taskId := some 4)
  |>.addTest "the heaviest wagon first" (do
      return assertEqual (some 95) (FreightTrain.heaviest ([⟨"steel", 95, false⟩, ⟨"oil", 80, true⟩] : List FreightTrain.Wagon))) (taskId := some 4)
  |>.addTest "a single wagon" (do
      return assertEqual (some 30) (FreightTrain.heaviest ([⟨"wood", 30, false⟩] : List FreightTrain.Wagon))) (taskId := some 4)
  |>.addTest "no heaviest wagon on an empty train" (do
      return assertEqual (none) (FreightTrain.heaviest ([] : List FreightTrain.Wagon))) (taskId := some 4)
  |>.addTest "adding two wagons" (do
      return assertEqual ([⟨"sand", 50, false⟩, ⟨"sand", 50, false⟩, ⟨"coal", 60, false⟩] : List FreightTrain.Wagon) (FreightTrain.addWagons 2 (⟨"sand", 50, false⟩ : FreightTrain.Wagon) ([⟨"coal", 60, false⟩] : List FreightTrain.Wagon))) (taskId := some 5)
  |>.addTest "adding no wagons" (do
      return assertEqual ([⟨"coal", 60, false⟩] : List FreightTrain.Wagon) (FreightTrain.addWagons 0 (⟨"sand", 50, false⟩ : FreightTrain.Wagon) ([⟨"coal", 60, false⟩] : List FreightTrain.Wagon))) (taskId := some 5)
  |>.addTest "building a train from nothing" (do
      return assertEqual ([⟨"oil", 80, true⟩, ⟨"oil", 80, true⟩, ⟨"oil", 80, true⟩] : List FreightTrain.Wagon) (FreightTrain.addWagons 3 (⟨"oil", 80, true⟩ : FreightTrain.Wagon) ([] : List FreightTrain.Wagon))) (taskId := some 5)

def main : IO UInt32 := do
  runTestSuitesWithExitCode [freightTrainTests]
