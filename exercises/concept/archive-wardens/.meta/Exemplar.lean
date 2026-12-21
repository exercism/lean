namespace ArchiveWardens

structure Frame where
  name : String
  springs : Nat := 2
  deriving Repr, BEq

/-- Returns the weight of a frame, in stone. -/
def Frame.weight (frame : Frame) : Nat :=
  10 + 3 * frame.springs

class Warden (α : Type) where
  frame : α → Frame
  duty : α → String
  report : α → String := fun warden => s!"{(frame warden).name}: {duty warden}"

class Guard (α : Type) extends Warden α where
  strength : α → Nat
  challenge : α → String := fun guard => s!"{(Warden.frame guard).name} bars the way"

structure Sweeper extends Frame where
  brooms : Nat
  deriving Repr, BEq

structure Sentry extends Frame where
  reach : Nat
  deriving Repr, BEq

def Sentry.reinforce (sentry : Sentry) : Sentry :=
  { sentry with springs := sentry.springs + 1, reach := sentry.reach * 2 }

def lighter (sweeper : Sweeper) (sentry : Sentry) : Frame :=
  if sweeper.weight <= sentry.weight then sweeper.toFrame else sentry.toFrame

instance : Warden Sweeper where
  frame sweeper := sweeper.toFrame
  duty sweeper := s!"sweeps with {sweeper.brooms} brooms"

instance : Guard Sentry where
  frame sentry := sentry.toFrame
  duty sentry := s!"guards {sentry.reach} paces"
  report sentry := s!"Sentry {sentry.name} reporting"
  strength sentry := sentry.springs * sentry.reach

def rollCall [Guard α] (guards : List α) (minimum : Nat) : List String :=
  guards.filter (fun guard => Guard.strength guard >= minimum) |>.map Warden.report

end ArchiveWardens
