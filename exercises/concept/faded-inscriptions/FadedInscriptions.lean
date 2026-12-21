namespace FadedInscriptions

structure Shelf (α : Type) where
  label : String
  items : List α
  deriving Repr, BEq

inductive Reading (α : Type) where
  | clear (value : α)
  | faded (value : α) (doubt : String)
  | lost
  deriving Repr, BEq

instance : Functor Shelf where
  map f shelf :=
    sorry --remove this line and implement the method

instance : Functor Reading where
  map f reading :=
    sorry --remove this line and implement the method

/-- Returns the fair copy of every text in `texts`. -/
def fairCopy [Functor f] (texts : f String) : f String :=
  sorry --remove this line and implement the function

/-- Returns `shelf` with every item paired with the label of the shelf. -/
def withShelfMark (shelf : Shelf α) : Shelf (String × α) :=
  sorry --remove this line and implement the function

/-- Returns `shelf` with every text replaced by its number of runes. -/
def runeCounts (shelf : Shelf (Reading String)) : Shelf (Reading Nat) :=
  sorry --remove this line and implement the function

end FadedInscriptions
