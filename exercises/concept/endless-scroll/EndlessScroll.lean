namespace EndlessScroll

/-- A strip of numbers from a drum of the Builders.
    `blank` is a strip that has run out.
    `line` holds the number that shows, and the rest of the scroll, which is only worked out when it is asked for. -/
inductive Scroll where
  | blank
  | line (number : Nat) (rest : Thunk Scroll)
  deriving Nonempty

/-- Returns a scroll with the given numbers, which then runs out. -/
def Scroll.ofList : List Nat → Scroll
  | [] => .blank
  | number :: numbers => .line number (Scroll.ofList numbers)

/-- Returns the first `count` numbers of `scroll`, or all of them if it runs out before. -/
def Scroll.first : Scroll → Nat → List Nat
  | .blank, _ => []
  | .line _ _, 0 => []
  | .line number rest, count + 1 => number :: rest.get.first count

/-- Returns the number that shows on a scroll, or Sefa's number for a blank scroll.
   Arguments:
   1. `scroll`: the scroll
   2. `reckon`: the number that Sefa works out from the tables
-/
def showing (scroll : Scroll) (reckon : Thunk Nat) : Nat :=
  sorry --remove this line and implement the function

/-- Returns the number that shows after some turns of the crank, if the scroll does not run out before.
   Arguments:
   1. `turns`: the number of turns of the crank
   2. `scroll`: the scroll
-/
def lineAfter (turns : Nat) (scroll : Scroll) : Option Nat :=
  sorry --remove this line and implement the function

/-- Returns the scroll of a wheel with the pegs `pegs`, which repeats their numbers for ever. -/
partial def pegged (pegs : List Nat) : Scroll :=
  sorry --remove this line and implement the function

/-- Returns the scroll whose lines are the sums of the lines of two scrolls.
   Arguments:
   1. `first`: the scroll of the first drum
   2. `second`: the scroll of the second drum
-/
def summed (first second : Scroll) : Scroll :=
  sorry --remove this line and implement the function

/-- Returns how many turns of the crank it takes until a number above a limit shows, if one ever does.
   Arguments:
   1. `limit`: the number that the line has to exceed
   2. `scroll`: the scroll
-/
def cranksUntil (limit : Nat) (scroll : Scroll) : Option Nat :=
  sorry --remove this line and implement the function

end EndlessScroll
