import LeanTest
import TravelPapers

open LeanTest

def travelPapersTests : TestSuite :=
  (TestSuite.empty "TravelPapers")
  |>.addTest "lowercase names" (do
      return assertEqual "Ilva QUILL" (TravelPapers.displayName "ilva" "quill")) (taskId := some 1)
  |>.addTest "capitalized names" (do
      return assertEqual "Tobin REED" (TravelPapers.displayName "Tobin" "Reed")) (taskId := some 1)
  |>.addTest "uppercase names" (do
      return assertEqual "SEFA ORRIN" (TravelPapers.displayName "SEFA" "ORRIN")) (taskId := some 1)
  |>.addTest "a scholar" (do
      return assertEqual "SCHOLAR" (TravelPapers.tradeLabel "scholar")) (taskId := some 2)
  |>.addTest "a trade with a capital letter" (do
      return assertEqual "NAVIGATOR" (TravelPapers.tradeLabel "Navigator")) (taskId := some 2)
  |>.addTest "no trade" (do
      return assertEqual "TRAVELER" (TravelPapers.tradeLabel "")) (taskId := some 2)
  |>.addTest "a scholar's pass" (do
      return assertEqual "#42 Ilva QUILL - SCHOLAR" (TravelPapers.passLine "ilva" "quill" "scholar" 42)) (taskId := some 3)
  |>.addTest "a pass without a trade" (do
      return assertEqual "#7 Tobin REED - TRAVELER" (TravelPapers.passLine "tobin" "reed" "" 7)) (taskId := some 3)
  |>.addTest "a navigator's pass" (do
      return assertEqual "#100 Sefa ORRIN - NAVIGATOR" (TravelPapers.passLine "Sefa" "Orrin" "navigator" 100)) (taskId := some 3)
  |>.addTest "a short pass line fits" (do
      return assertEqual true (TravelPapers.fitsOnSeal "ilva" "quill" "scholar" 42)) (taskId := some 4)
  |>.addTest "a long pass line does not fit" (do
      return assertEqual false (TravelPapers.fitsOnSeal "bartholomew" "underhill" "navigator" 1234)) (taskId := some 4)
  |>.addTest "a line of exactly 30 characters fits" (do
      return assertEqual true (TravelPapers.fitsOnSeal "corvin" "ashcroft" "scholar" 100)) (taskId := some 4)
  |>.addTest "a line of 31 characters does not fit" (do
      return assertEqual false (TravelPapers.fitsOnSeal "corvin" "ashcroft" "scholar" 1000)) (taskId := some 4)

def main : IO UInt32 := do
  runTestSuitesWithExitCode [travelPapersTests]
