import LeanTest
import ForkingTunnels

open LeanTest

def forkingTunnelsTests : TestSuite :=
  (TestSuite.empty "ForkingTunnels")
  |>.addTest "a cave of one chamber" (do
      return assertEqual (ForkingTunnels.Cave.chamber "Atrium" 90 ForkingTunnels.Cave.deadEnd ForkingTunnels.Cave.deadEnd) (ForkingTunnels.Cave.chamber "Atrium" 90 .deadEnd .deadEnd)) (taskId := some 1)
  |>.addTest "the example cave" (do
      return assertEqual 4 (ForkingTunnels.chamberCount (ForkingTunnels.Cave.chamber "Atrium" 90 (.chamber "Bindery" 50 (.chamber "Cellar" 30 .deadEnd .deadEnd) .deadEnd) (.chamber "Dome" 55 .deadEnd .deadEnd)))) (taskId := some 2)
  |>.addTest "a dead end" (do
      return assertEqual 0 (ForkingTunnels.chamberCount (ForkingTunnels.Cave.deadEnd))) (taskId := some 2)
  |>.addTest "a single chamber" (do
      return assertEqual 1 (ForkingTunnels.chamberCount (ForkingTunnels.Cave.chamber "Atrium" 90 .deadEnd .deadEnd))) (taskId := some 2)
  |>.addTest "the depth of the example cave" (do
      return assertEqual 3 (ForkingTunnels.depth (ForkingTunnels.Cave.chamber "Atrium" 90 (.chamber "Bindery" 50 (.chamber "Cellar" 30 .deadEnd .deadEnd) .deadEnd) (.chamber "Dome" 55 .deadEnd .deadEnd)))) (taskId := some 3)
  |>.addTest "a depth of one for a single chamber" (do
      return assertEqual 1 (ForkingTunnels.depth (ForkingTunnels.Cave.chamber "Atrium" 90 .deadEnd .deadEnd))) (taskId := some 3)
  |>.addTest "no depth for a dead end" (do
      return assertEqual 0 (ForkingTunnels.depth (ForkingTunnels.Cave.deadEnd))) (taskId := some 3)
  |>.addTest "the longest way is on the right" (do
      return assertEqual 4 (ForkingTunnels.depth (ForkingTunnels.Cave.chamber "Atrium" 90 .deadEnd (.chamber "Dome" 55 .deadEnd (.chamber "Engine" 40 .deadEnd (.chamber "Furnace" 25 .deadEnd .deadEnd)))))) (taskId := some 3)
  |>.addTest "the oil in the example cave" (do
      return assertEqual 225 (ForkingTunnels.totalOil (ForkingTunnels.Cave.chamber "Atrium" 90 (.chamber "Bindery" 50 (.chamber "Cellar" 30 .deadEnd .deadEnd) .deadEnd) (.chamber "Dome" 55 .deadEnd .deadEnd)))) (taskId := some 4)
  |>.addTest "no oil in a dead end" (do
      return assertEqual 0 (ForkingTunnels.totalOil (ForkingTunnels.Cave.deadEnd))) (taskId := some 4)
  |>.addTest "the oil of a single chamber" (do
      return assertEqual 90 (ForkingTunnels.totalOil (ForkingTunnels.Cave.chamber "Atrium" 90 .deadEnd .deadEnd))) (taskId := some 4)
  |>.addTest "the route through the example cave" (do
      return assertEqual ["Atrium", "Bindery", "Cellar", "Dome"] (ForkingTunnels.route (ForkingTunnels.Cave.chamber "Atrium" 90 (.chamber "Bindery" 50 (.chamber "Cellar" 30 .deadEnd .deadEnd) .deadEnd) (.chamber "Dome" 55 .deadEnd .deadEnd)))) (taskId := some 5)
  |>.addTest "no route through a dead end" (do
      return assertEqual (([] : List String)) (ForkingTunnels.route (ForkingTunnels.Cave.deadEnd))) (taskId := some 5)
  |>.addTest "the left passage comes first" (do
      return assertEqual ["Atrium", "Bindery", "Dome", "Engine", "Furnace"] (ForkingTunnels.route (ForkingTunnels.Cave.chamber "Atrium" 90 (.chamber "Bindery" 50 .deadEnd .deadEnd) (.chamber "Dome" 55 (.chamber "Engine" 40 .deadEnd .deadEnd) (.chamber "Furnace" 25 .deadEnd .deadEnd))))) (taskId := some 5)
  |>.addTest "two chambers" (do
      return assertEqual (ForkingTunnels.Cave.chamber "Atrium" 91 .deadEnd (.chamber "Dome" 56 .deadEnd .deadEnd)) (ForkingTunnels.refill 1 (ForkingTunnels.Cave.chamber "Atrium" 90 .deadEnd (.chamber "Dome" 55 .deadEnd .deadEnd)))) (taskId := some 6)
  |>.addTest "refilling a dead end" (do
      return assertEqual (ForkingTunnels.Cave.deadEnd) (ForkingTunnels.refill 1 (ForkingTunnels.Cave.deadEnd))) (taskId := some 6)
  |>.addTest "refilling the example cave" (do
      return assertEqual (ForkingTunnels.Cave.chamber "Atrium" 95 (.chamber "Bindery" 55 (.chamber "Cellar" 35 .deadEnd .deadEnd) .deadEnd) (.chamber "Dome" 60 .deadEnd .deadEnd)) (ForkingTunnels.refill 5 (ForkingTunnels.Cave.chamber "Atrium" 90 (.chamber "Bindery" 50 (.chamber "Cellar" 30 .deadEnd .deadEnd) .deadEnd) (.chamber "Dome" 55 .deadEnd .deadEnd)))) (taskId := some 6)

def main : IO UInt32 := do
  runTestSuitesWithExitCode [forkingTunnelsTests]
