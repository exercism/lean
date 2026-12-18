namespace StorageLocker

structure Locker (α : Type) where
  number : Nat
  items : List α
  deriving Repr, BEq

/-- Returns the locker with an item added.
   Arguments:
   1. `locker`: the locker
   2. `item`: the item to store
-/
def store (locker : Locker α) (item : α) : Locker α :=
  sorry --remove this line and implement the function

/-- Returns the two lockers with their items swapped.
   Arguments:
   1. `a`: the first locker
   2. `b`: the second locker
-/
def swapContents (a b : Locker α) : Locker α × Locker α :=
  sorry --remove this line and implement the function

/-- Returns the locker with a function applied to every item.
   Arguments:
   1. `f`: the function that changes an item
   2. `locker`: the locker
-/
def mapLocker (f : α → β) (locker : Locker α) : Locker β :=
  sorry --remove this line and implement the function

-- Define `takeOut` here, with its whole signature: it works for lockers of any type of item.

end StorageLocker
