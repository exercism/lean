namespace SealedChests

structure Chest (α : Type) where
  number : Nat
  items : List α
  deriving Repr, BEq

def store (chest : Chest α) (item : α) : Chest α :=
  { chest with items := chest.items ++ [item] }

def swapContents (a b : Chest α) : Chest α × Chest α :=
  ({ a with items := b.items }, { b with items := a.items })

def mapChest (f : α → β) (chest : Chest α) : Chest β :=
  { number := chest.number, items := chest.items.map f }

def takeOut (chest : Chest α) : Option (α × Chest α) :=
  match chest.items with
  | [] => none
  | first :: rest => some (first, { chest with items := rest })

end SealedChests
