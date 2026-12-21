import LeanTest
import ArchiveWardens

open LeanTest

/-- A guard that the exercise file does not know. -/
structure Hound where
  name : String
  teeth : Nat

instance : ArchiveWardens.Guard Hound where
  frame hound := { name := hound.name }
  duty hound := s!"shows {hound.teeth} teeth"
  strength hound := hound.teeth

def archiveWardensTests : TestSuite :=
  (TestSuite.empty "ArchiveWardens")
  |>.addTest "a sweeper has the default number of springs" (do
      return assertEqual 2 (({ name := "Dust", brooms := 3 } : ArchiveWardens.Sweeper).springs)) (taskId := some 1)
  |>.addTest "a sweeper has its brooms" (do
      return assertEqual 3 (({ name := "Dust", brooms := 3 } : ArchiveWardens.Sweeper).brooms)) (taskId := some 1)
  |>.addTest "a sweeper is built on a frame" (do
      return assertEqual ({ name := "Dust" } : ArchiveWardens.Frame) (({ name := "Dust", brooms := 3 } : ArchiveWardens.Sweeper).toFrame)) (taskId := some 1)
  |>.addTest "a sentry has its reach" (do
      return assertEqual 4 (({ name := "Bolt", springs := 5, reach := 4 } : ArchiveWardens.Sentry).reach)) (taskId := some 1)
  |>.addTest "a sentry is built on a frame" (do
      return assertEqual ({ name := "Bolt", springs := 5 } : ArchiveWardens.Frame) (({ name := "Bolt", springs := 5, reach := 4 } : ArchiveWardens.Sentry).toFrame)) (taskId := some 1)
  |>.addTest "sentries can be compared" (do
      return assertEqual true (({ name := "Pin", reach := 1 } : ArchiveWardens.Sentry) == { name := "Pin", springs := 2, reach := 1 })) (taskId := some 1)
  |>.addTest "sweepers can be compared" (do
      return assertEqual false (({ name := "Dust", brooms := 3 } : ArchiveWardens.Sweeper) == ({ name := "Mop", springs := 9, brooms := 1 } : ArchiveWardens.Sweeper))) (taskId := some 1)
  |>.addTest "a sentry with five springs" (do
      return assertEqual ({ name := "Bolt", springs := 6, reach := 8 } : ArchiveWardens.Sentry) (ArchiveWardens.Sentry.reinforce ({ name := "Bolt", springs := 5, reach := 4 } : ArchiveWardens.Sentry))) (taskId := some 2)
  |>.addTest "a sentry with the default springs" (do
      return assertEqual ({ name := "Pin", springs := 3, reach := 2 } : ArchiveWardens.Sentry) (ArchiveWardens.Sentry.reinforce ({ name := "Pin", reach := 1 } : ArchiveWardens.Sentry))) (taskId := some 2)
  |>.addTest "a sentry that is reinforced twice" (do
      return assertEqual ({ name := "Pin", springs := 4, reach := 4 } : ArchiveWardens.Sentry) (ArchiveWardens.Sentry.reinforce (ArchiveWardens.Sentry.reinforce ({ name := "Pin", reach := 1 } : ArchiveWardens.Sentry)))) (taskId := some 2)
  |>.addTest "the sweeper is lighter" (do
      return assertEqual ({ name := "Dust" } : ArchiveWardens.Frame) (ArchiveWardens.lighter ({ name := "Dust", brooms := 3 } : ArchiveWardens.Sweeper) ({ name := "Bolt", springs := 5, reach := 4 } : ArchiveWardens.Sentry))) (taskId := some 3)
  |>.addTest "the sentry is lighter" (do
      return assertEqual ({ name := "Bolt", springs := 5 } : ArchiveWardens.Frame) (ArchiveWardens.lighter ({ name := "Mop", springs := 9, brooms := 1 } : ArchiveWardens.Sweeper) ({ name := "Bolt", springs := 5, reach := 4 } : ArchiveWardens.Sentry))) (taskId := some 3)
  |>.addTest "both weigh the same" (do
      return assertEqual ({ name := "Dust" } : ArchiveWardens.Frame) (ArchiveWardens.lighter ({ name := "Dust", brooms := 3 } : ArchiveWardens.Sweeper) ({ name := "Pin", reach := 1 } : ArchiveWardens.Sentry))) (taskId := some 3)
  |>.addTest "the duty of a sweeper" (do
      return assertEqual "sweeps with 3 brooms" (ArchiveWardens.Warden.duty ({ name := "Dust", brooms := 3 } : ArchiveWardens.Sweeper))) (taskId := some 4)
  |>.addTest "the frame of a sweeper" (do
      return assertEqual ({ name := "Mop", springs := 9 } : ArchiveWardens.Frame) (ArchiveWardens.Warden.frame ({ name := "Mop", springs := 9, brooms := 1 } : ArchiveWardens.Sweeper))) (taskId := some 4)
  |>.addTest "the report of a sweeper" (do
      return assertEqual "Dust: sweeps with 3 brooms" (ArchiveWardens.Warden.report ({ name := "Dust", brooms := 3 } : ArchiveWardens.Sweeper))) (taskId := some 4)
  |>.addTest "the report of another sweeper" (do
      return assertEqual "Mop: sweeps with 1 brooms" (ArchiveWardens.Warden.report ({ name := "Mop", springs := 9, brooms := 1 } : ArchiveWardens.Sweeper))) (taskId := some 4)
  |>.addTest "the strength of a sentry" (do
      return assertEqual 20 (ArchiveWardens.Guard.strength ({ name := "Bolt", springs := 5, reach := 4 } : ArchiveWardens.Sentry))) (taskId := some 5)
  |>.addTest "the strength of a small sentry" (do
      return assertEqual 2 (ArchiveWardens.Guard.strength ({ name := "Pin", reach := 1 } : ArchiveWardens.Sentry))) (taskId := some 5)
  |>.addTest "the duty of a sentry" (do
      return assertEqual "guards 4 paces" (ArchiveWardens.Warden.duty ({ name := "Bolt", springs := 5, reach := 4 } : ArchiveWardens.Sentry))) (taskId := some 5)
  |>.addTest "the frame of a sentry" (do
      return assertEqual ({ name := "Bolt", springs := 5 } : ArchiveWardens.Frame) (ArchiveWardens.Warden.frame ({ name := "Bolt", springs := 5, reach := 4 } : ArchiveWardens.Sentry))) (taskId := some 5)
  |>.addTest "the report of a sentry" (do
      return assertEqual "Sentry Bolt reporting" (ArchiveWardens.Warden.report ({ name := "Bolt", springs := 5, reach := 4 } : ArchiveWardens.Sentry))) (taskId := some 5)
  |>.addTest "the challenge of a sentry" (do
      return assertEqual "Pin bars the way" (ArchiveWardens.Guard.challenge ({ name := "Pin", reach := 1 } : ArchiveWardens.Sentry))) (taskId := some 5)
  |>.addTest "every sentry is strong enough" (do
      return assertEqual ["Sentry Bolt reporting", "Sentry Pin reporting"] (ArchiveWardens.rollCall [({ name := "Bolt", springs := 5, reach := 4 } : ArchiveWardens.Sentry), ({ name := "Pin", reach := 1 } : ArchiveWardens.Sentry)] 2)) (taskId := some 6)
  |>.addTest "one sentry is too weak" (do
      return assertEqual ["Sentry Bolt reporting"] (ArchiveWardens.rollCall [({ name := "Bolt", springs := 5, reach := 4 } : ArchiveWardens.Sentry), ({ name := "Pin", reach := 1 } : ArchiveWardens.Sentry)] 10)) (taskId := some 6)
  |>.addTest "no sentry is strong enough" (do
      return assertEqual ([] : List String) (ArchiveWardens.rollCall [({ name := "Bolt", springs := 5, reach := 4 } : ArchiveWardens.Sentry), ({ name := "Pin", reach := 1 } : ArchiveWardens.Sentry)] 21)) (taskId := some 6)
  |>.addTest "guards of another kind" (do
      return assertEqual ["Rust: shows 12 teeth", "Gnaw: shows 30 teeth"] (ArchiveWardens.rollCall [Hound.mk "Rust" 12, Hound.mk "Gnaw" 30, Hound.mk "Pup" 4] 12)) (taskId := some 6)
  |>.addTest "no guards" (do
      return assertEqual ([] : List String) (ArchiveWardens.rollCall ([] : List Hound) 0)) (taskId := some 6)

def main : IO UInt32 := do
  runTestSuitesWithExitCode [archiveWardensTests]
