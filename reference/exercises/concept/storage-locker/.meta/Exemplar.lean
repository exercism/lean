namespace StorageLocker

structure Locker (α : Type) where
  number : Nat
  items : List α
  deriving Repr, BEq

def store (locker : Locker α) (item : α) : Locker α :=
  { locker with items := locker.items ++ [item] }

def swapContents (a b : Locker α) : Locker α × Locker α :=
  ({ a with items := b.items }, { b with items := a.items })

def mapLocker (f : α → β) (locker : Locker α) : Locker β :=
  { number := locker.number, items := locker.items.map f }

def takeOut (locker : Locker α) : Option (α × Locker α) :=
  match locker.items with
  | [] => none
  | first :: rest => some (first, { locker with items := rest })

end StorageLocker
