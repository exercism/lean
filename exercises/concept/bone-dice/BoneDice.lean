namespace BoneDice

/-- Rolls two dice, and returns their total and the next generator. -/
def rollTotal (gen : StdGen) : Nat × StdGen :=
  sorry --remove this line and implement the function

/-- Rolls dice one after another, and returns the rolls and the next generator.
   Arguments:
   1. `count`: the number of dice
   2. `gen`: the generator
-/
def rollMany (count : Nat) (gen : StdGen) : List Nat × StdGen :=
  sorry --remove this line and implement the function

/-- Draws one lot, and returns it with the lots that are left, and the next generator.
   Arguments:
   1. `cup`: the names in the cup
   2. `gen`: the generator
-/
def drawLot (cup : List String) (gen : StdGen) : Option (String × List String) × StdGen :=
  sorry --remove this line and implement the function

/-- Draws every lot, and returns the names in the order of the draws, and the next generator.
   Arguments:
   1. `cup`: the names in the cup
   2. `gen`: the generator
-/
def drawingOrder (cup : List String) (gen : StdGen) : List String × StdGen :=
  sorry --remove this line and implement the function

/-- Plays a game again, and returns its rolls.
   Arguments:
   1. `seed`: the seed of the game
   2. `count`: the number of dice that the game rolls
-/
def replay (seed count : Nat) : IO (List Nat) :=
  sorry --remove this line and implement the function

end BoneDice
