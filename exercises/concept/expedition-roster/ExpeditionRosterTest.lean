import LeanTest
import ExpeditionRoster

open LeanTest

def expeditionRosterTests : TestSuite :=
  (TestSuite.empty "ExpeditionRoster")
  |>.addTest "a member built from a name" (do
      return assertEqual (ExpeditionRoster.Member.mk "Sefa" 1 100 0) (({ name := "Sefa" } : ExpeditionRoster.Member))) (taskId := some 1)
  |>.addTest "a new member has default values" (do
      return assertEqual ({ name := "Tobin", rank := 1, stamina := 100, coins := 0 } : ExpeditionRoster.Member) (ExpeditionRoster.enlist "Tobin")) (taskId := some 2)
  |>.addTest "a new member keeps their name" (do
      return assertEqual ({ name := "Brann", rank := 1, stamina := 100, coins := 0 } : ExpeditionRoster.Member) (ExpeditionRoster.enlist "Brann")) (taskId := some 2)
  |>.addTest "a hard day" (do
      return assertEqual ({ name := "Tobin", rank := 1, stamina := 70, coins := 0 } : ExpeditionRoster.Member) (ExpeditionRoster.tire ({ name := "Tobin" } : ExpeditionRoster.Member) 30)) (taskId := some 3)
  |>.addTest "a day harder than the stamina left" (do
      return assertEqual ({ name := "Tobin", rank := 1, stamina := 0, coins := 0 } : ExpeditionRoster.Member) (ExpeditionRoster.tire ({ name := "Tobin", stamina := 40 } : ExpeditionRoster.Member) 150)) (taskId := some 3)
  |>.addTest "other fields are unchanged" (do
      return assertEqual ({ name := "Brann", rank := 4, stamina := 100, coins := 33 } : ExpeditionRoster.Member) (ExpeditionRoster.tire ({ name := "Brann", rank := 4, stamina := 120, coins := 33 } : ExpeditionRoster.Member) 20)) (taskId := some 3)
  |>.addTest "from rank 1 to rank 2" (do
      return assertEqual ({ name := "Tobin", rank := 2, stamina := 110, coins := 0 } : ExpeditionRoster.Member) (ExpeditionRoster.promote ({ name := "Tobin" } : ExpeditionRoster.Member))) (taskId := some 4)
  |>.addTest "a promotion restores a tired member" (do
      return assertEqual ({ name := "Brann", rank := 4, stamina := 130, coins := 7 } : ExpeditionRoster.Member) (ExpeditionRoster.promote ({ name := "Brann", rank := 3, stamina := 12, coins := 7 } : ExpeditionRoster.Member))) (taskId := some 4)
  |>.addTest "a tonic restores 25" (do
      return assertEqual ({ name := "Tobin", rank := 1, stamina := 75, coins := 5 } : ExpeditionRoster.Member) (ExpeditionRoster.buyTonic ({ name := "Tobin", stamina := 50, coins := 15 } : ExpeditionRoster.Member))) (taskId := some 5)
  |>.addTest "a tonic does not restore above the highest stamina" (do
      return assertEqual ({ name := "Tobin", rank := 1, stamina := 100, coins := 5 } : ExpeditionRoster.Member) (ExpeditionRoster.buyTonic ({ name := "Tobin", stamina := 90, coins := 15 } : ExpeditionRoster.Member))) (taskId := some 5)
  |>.addTest "not enough coins" (do
      return assertEqual ({ name := "Tobin", rank := 1, stamina := 50, coins := 5 } : ExpeditionRoster.Member) (ExpeditionRoster.buyTonic ({ name := "Tobin", stamina := 50, coins := 5 } : ExpeditionRoster.Member))) (taskId := some 5)
  |>.addTest "exactly enough coins" (do
      return assertEqual ({ name := "Brann", rank := 3, stamina := 35, coins := 0 } : ExpeditionRoster.Member) (ExpeditionRoster.buyTonic ({ name := "Brann", rank := 3, stamina := 10, coins := 10 } : ExpeditionRoster.Member))) (taskId := some 5)

def main : IO UInt32 := do
  runTestSuitesWithExitCode [expeditionRosterTests]
