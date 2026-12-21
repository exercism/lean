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

def showing (scroll : Scroll) (reckon : Thunk Nat) : Nat :=
  match scroll with
  | .blank => reckon.get
  | .line number _ => number

def lineAfter (turns : Nat) (scroll : Scroll) : Option Nat :=
  match turns, scroll with
  | _, .blank => none
  | 0, .line number _ => some number
  | turns + 1, .line _ rest => lineAfter turns rest.get

partial def pegged (pegs : List Nat) : Scroll :=
  go pegs
where
  go : List Nat → Scroll
    | [] => if pegs.isEmpty then .blank else go pegs
    | number :: later => .line number (go later)

def summed (first second : Scroll) : Scroll :=
  match first, second with
  | .line a restA, .line b restB => .line (a + b) (summed restA.get restB.get)
  | _, _ => .blank

def cranksUntil (limit : Nat) (scroll : Scroll) : Option Nat :=
  match scroll with
  | .blank => none
  | .line number rest =>
    if number > limit then some 0 else (cranksUntil limit rest.get).map (· + 1)

end EndlessScroll
