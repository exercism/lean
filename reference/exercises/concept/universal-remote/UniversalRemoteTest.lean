import LeanTest
import UniversalRemote

open LeanTest

def universalRemoteTests : TestSuite :=
  (TestSuite.empty "UniversalRemote")
  |>.addTest "the label of a TV" (do
      return assertEqual "Sola TV" (UniversalRemote.Device.label ({ brand := "Sola", inches := 50, on := true } : UniversalRemote.TV))) (taskId := some 1)
  |>.addTest "a TV that is on" (do
      return assertEqual 100 (UniversalRemote.Device.powerUsage ({ brand := "Sola", inches := 50, on := true } : UniversalRemote.TV))) (taskId := some 1)
  |>.addTest "a TV that is off" (do
      return assertEqual 1 (UniversalRemote.Device.powerUsage ({ brand := "Sola", inches := 50, on := false } : UniversalRemote.TV))) (taskId := some 1)
  |>.addTest "a large TV" (do
      return assertEqual 170 (UniversalRemote.Device.powerUsage ({ brand := "Vista", inches := 85, on := true } : UniversalRemote.TV))) (taskId := some 1)
  |>.addTest "the label of a speaker" (do
      return assertEqual "Kitchen speaker" (UniversalRemote.Device.label ({ room := "Kitchen", volume := 25 } : UniversalRemote.Speaker))) (taskId := some 2)
  |>.addTest "a speaker" (do
      return assertEqual 7 (UniversalRemote.Device.powerUsage ({ room := "Kitchen", volume := 25 } : UniversalRemote.Speaker))) (taskId := some 2)
  |>.addTest "a silent speaker" (do
      return assertEqual 5 (UniversalRemote.Device.powerUsage ({ room := "Hall", volume := 0 } : UniversalRemote.Speaker))) (taskId := some 2)
  |>.addTest "a speaker at a round volume" (do
      return assertEqual 14 (UniversalRemote.Device.powerUsage ({ room := "Hall", volume := 90 } : UniversalRemote.Speaker))) (taskId := some 2)
  |>.addTest "two speakers" (do
      return assertEqual 12 (UniversalRemote.totalPower ([{ room := "Kitchen", volume := 25 }, { room := "Hall", volume := 0 }] : List UniversalRemote.Speaker))) (taskId := some 3)
  |>.addTest "no devices" (do
      return assertEqual 0 (UniversalRemote.totalPower (([] : List UniversalRemote.TV)))) (taskId := some 3)
  |>.addTest "two TVs" (do
      return assertEqual 101 (UniversalRemote.totalPower ([{ brand := "Sola", inches := 50, on := true }, { brand := "Vista", inches := 85, on := false }] : List UniversalRemote.TV))) (taskId := some 3)
  |>.addTest "a TV" (do
      return assertEqual "Sola TV: 100 W" (UniversalRemote.statusLine ({ brand := "Sola", inches := 50, on := true } : UniversalRemote.TV))) (taskId := some 4)
  |>.addTest "the status of a speaker" (do
      return assertEqual "Hall speaker: 14 W" (UniversalRemote.statusLine ({ room := "Hall", volume := 90 } : UniversalRemote.Speaker))) (taskId := some 4)
  |>.addTest "the status of a TV that is off" (do
      return assertEqual "Vista TV: 1 W" (UniversalRemote.statusLine ({ brand := "Vista", inches := 85, on := false } : UniversalRemote.TV))) (taskId := some 4)
  |>.addTest "the speaker that uses more power" (do
      return assertEqual (some "Hall speaker") (UniversalRemote.mostPower ([{ room := "Kitchen", volume := 25 }, { room := "Hall", volume := 90 }] : List UniversalRemote.Speaker))) (taskId := some 5)
  |>.addTest "no device uses the most power in an empty list" (do
      return assertEqual ((none : Option String)) (UniversalRemote.mostPower (([] : List UniversalRemote.Speaker)))) (taskId := some 5)
  |>.addTest "a tie goes to the first device" (do
      return assertEqual (some "Vista TV") (UniversalRemote.mostPower ([{ brand := "Sola", inches := 40, on := false }, { brand := "Vista", inches := 50, on := true }, { brand := "Nova", inches := 50, on := true }] : List UniversalRemote.TV))) (taskId := some 5)
  |>.addTest "a single device" (do
      return assertEqual (some "Sola TV") (UniversalRemote.mostPower ([{ brand := "Sola", inches := 40, on := false }] : List UniversalRemote.TV))) (taskId := some 5)

def main : IO UInt32 := do
  runTestSuitesWithExitCode [universalRemoteTests]
