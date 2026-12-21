namespace WhisperingWarren

-- Define the types `Chamber` and `Passage` here, each with a constructor `mk`.

mutual
  /-- Returns what is heard of a call of strength `n`. -/
  def call (n : Nat) : List String :=
    sorry --remove this line and implement the function

  /-- Returns what is heard of an echo of strength `n`. -/
  def echo (n : Nat) : List String :=
    sorry --remove this line and implement the function
end

/-- Returns how many chambers the warren has, counting `warren` itself. -/
def chamberCount (warren : Chamber) : Nat :=
  sorry --remove this line and implement the function

/-- Returns the distance from `warren` to its farthest chamber, in paces. -/
def farthest (warren : Chamber) : Nat :=
  sorry --remove this line and implement the function

/-- Returns the names of the chambers of `warren` that have no exits. -/
def deadEnds (warren : Chamber) : List String :=
  sorry --remove this line and implement the function

end WhisperingWarren
