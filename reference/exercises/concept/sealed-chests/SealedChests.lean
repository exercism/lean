namespace SealedChests

structure Chest (α : Type) where
  number : Nat
  items : List α
  deriving Repr, BEq

/-- Returns the chest with an item added.
   Arguments:
   1. `chest`: the chest
   2. `item`: the item to store
-/
def store (chest : Chest α) (item : α) : Chest α :=
  sorry --remove this line and implement the function

/-- Returns the two chests with their items swapped.
   Arguments:
   1. `a`: the first chest
   2. `b`: the second chest
-/
def swapContents (a b : Chest α) : Chest α × Chest α :=
  sorry --remove this line and implement the function

/-- Returns the chest with a function applied to every item.
   Arguments:
   1. `f`: the function that changes an item
   2. `chest`: the chest
-/
def mapChest (f : α → β) (chest : Chest α) : Chest β :=
  sorry --remove this line and implement the function

-- Define `takeOut` here, with its whole signature: it works for chests of any type of item.

end SealedChests
