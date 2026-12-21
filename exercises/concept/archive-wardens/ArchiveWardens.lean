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

-- Define the structures `Sweeper` and `Sentry` here.

/-- Returns the sentry with one more spring and twice the reach. -/
def Sentry.reinforce (sentry : Sentry) : Sentry :=
  sorry --remove this line and implement the function

/-- Returns the frame of the lighter of two wardens.
   Arguments:
   1. `sweeper`: a sweeper
   2. `sentry`: a sentry
-/
def lighter (sweeper : Sweeper) (sentry : Sentry) : Frame :=
  sorry --remove this line and implement the function

instance : Warden Sweeper where
  frame sweeper :=
    sorry --remove this line and implement the method
  duty sweeper :=
    sorry --remove this line and implement the method

instance : Guard Sentry where
  frame sentry :=
    sorry --remove this line and implement the method
  duty sentry :=
    sorry --remove this line and implement the method
  strength sentry :=
    sorry --remove this line and implement the method

/-- Returns the reports of the guards that are strong enough.
   Arguments:
   1. `guards`: the guards
   2. `minimum`: the strength that a guard needs
-/
def rollCall [Guard α] (guards : List α) (minimum : Nat) : List String :=
  sorry --remove this line and implement the function

end ArchiveWardens
