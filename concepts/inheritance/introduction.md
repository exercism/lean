# Introduction

Types often have a part in common.
A tool and a lamp both have a name and a weight, and each has something of its own.
Instead of writing the common fields twice, a structure can extend another structure, and a class can extend another class.

## Extending a structure

`extends` gives a structure all the fields of another one, which is called its parent.

```lean
structure Item where
  name : String
  weight : Nat := 1
  deriving Repr

structure Tool extends Item where
  uses : Nat
  deriving Repr

def pick : Tool := { name := "pick", weight := 6, uses := 40 }
def chalk : Tool := { name := "chalk", uses := 12 }
```

The fields of the parent are fields of the new structure, with their default values.
They are read, and updated, like its own fields.

```lean
#eval pick.name                            -- "pick"
#eval chalk.weight                         -- 1
#eval { pick with weight := 5, uses := 39 }
-- { toItem := { name := "pick", weight := 5 }, uses := 39 }
```

## The parent inside the child

The last answer shows how a `Tool` is stored: it holds a whole `Item`, in a field called `toItem`, next to its own fields.

In Lean, a `Tool` is not an `Item`.
A function that takes an `Item` does not accept a `Tool`, but it accepts the tool's `toItem`.

```lean
def label (item : Item) : String :=
  s!"{item.name} ({item.weight} stone)"

#eval label pick.toItem -- "pick (6 stone)"
```

Dot notation is more forgiving.
A function in the namespace of the parent can be called on a value of the child, and Lean passes the parent part for you.

```lean
def Item.isHeavy (item : Item) : Bool :=
  item.weight > 5

#eval pick.isHeavy  -- true
#eval chalk.isHeavy -- false
```

## Extending a class

A class can extend another class in the same way.
An instance of the new class provides the methods of both.

```lean
class Named (α : Type) where
  name : α → String

class Priced (α : Type) extends Named α where
  price : α → Nat

structure Gem where
  kind : String
  carats : Nat

instance : Priced Gem where
  name gem := gem.kind
  price gem := gem.carats * 100
```

A function that asks for `Priced` can use the methods of `Named` as well.
And a type with a `Priced` instance can be used wherever a `Named` instance is asked for: the one instance covers both.

```lean
def priceTag [Priced α] (x : α) : String :=
  s!"{Named.name x}: {Priced.price x}"

def shout [Named α] (x : α) : String :=
  (Named.name x).toUpper

def ruby : Gem := { kind := "ruby", carats := 3 }

#eval priceTag ruby -- "ruby: 300"
#eval shout ruby    -- "RUBY"
```

## Default methods

A class can give a method a default implementation, after `:=`.
The default is a function, and it may use the other methods of the class.

```lean
class Greeter (α : Type) where
  name : α → String
  greeting : α → String := fun x => s!"Hello, {name x}!"
```

An instance may leave out a method that has a default, or define it anyway, which overrides the default.

```lean
structure Guest where
  name : String

structure Captain where
  name : String

instance : Greeter Guest where
  name guest := guest.name

instance : Greeter Captain where
  name captain := captain.name
  greeting captain := s!"Aye aye, Captain {captain.name}!"

#eval Greeter.greeting (Guest.mk "Ana")  -- "Hello, Ana!"
#eval Greeter.greeting (Captain.mk "Bo") -- "Aye aye, Captain Bo!"
```
