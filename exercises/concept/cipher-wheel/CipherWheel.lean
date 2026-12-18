namespace CipherWheel

/-- Returns the position of `letter` on the wheel, starting at 0 for `a`. -/
def alphabetIndex (letter : Char) : Nat :=
  sorry --remove this line and implement the function

/-- Returns the lowercase letter at `position` on the wheel. -/
def letterAt (position : Nat) : Char :=
  sorry --remove this line and implement the function

/-- Returns the lowercase letter found by turning the wheel forward.
   Arguments:
   1. `letter`: the letter to start from
   2. `steps`: how many steps to turn the wheel
-/
def shiftLetter (letter : Char) (steps : Nat) : Char :=
  sorry --remove this line and implement the function

/-- Returns the encoded character, keeping the case of letters and leaving other characters unchanged.
   Arguments:
   1. `char`: the character to encode
   2. `steps`: how many steps to turn the wheel
-/
def encode (char : Char) (steps : Nat) : Char :=
  sorry --remove this line and implement the function

end CipherWheel
