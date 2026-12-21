# About

Types often have a part in common.
A tool and a lamp both have a name and a weight, and each has something of its own: a tool wears out, and a lamp burns oil.

You could write the fields `name` and `weight` in both structures.
But then every function that only needs a name and a weight has to be written twice as well, once for each type.

**Inheritance** avoids the repetition: a new type is built on top of an existing one, takes over everything that the existing one has, and adds to it.
In Lean, a structure can extend another structure, and a class can extend another class.

## Extending a structure

`extends` gives a structure all the fields of another one.
The structure that is extended is called the **parent**, and the new one is called the **child**.

```lean
structure Item where
  name : String
  weight : Nat := 1
  deriving Repr

structure Tool extends Item where
  uses : Nat
  deriving Repr
```

A `Tool` has three fields: `name` and `weight`, which come from `Item`, and `uses`, which is its own.
A value is built as if all three had been declared in `Tool`.

```lean
def pick : Tool := { name := "pick", weight := 6, uses := 40 }
def chalk : Tool := { name := "chalk", uses := 12 }
```

`chalk` gives no weight, so it gets the default value that `Item` declares.
The fields of the parent are read like the child's own fields.

```lean
#eval pick.name    -- "pick"
#eval pick.uses    -- 40
#eval chalk.weight -- 1
```

They are updated like its own fields too.

```lean
#eval { pick with weight := 5, uses := 39 }
-- { toItem := { name := "pick", weight := 5 }, uses := 39 }
```

## The parent inside the child

Look at the last answer again: it is not printed as three fields side by side.
It shows how a `Tool` is really stored: it holds a whole `Item`, in a field called `toItem`, next to its own field `uses`.
Lean creates this field for every parent, and names it `to` followed by the name of the parent.

This matters as soon as a function asks for an `Item`.

```lean
def label (item : Item) : String :=
  s!"{item.name} ({item.weight} stone)"
```

If you come from a language with classes, such as Python or Java, you may expect `label pick` to work, because "a tool is an item".
In Lean, a `Tool` is not an `Item`: they are two different types, and `label pick` is a type error.
A tool contains an item, though, and `toItem` hands it over.

```lean
#eval label pick.toItem -- "pick (6 stone)"
```

Dot notation is more forgiving.
When a function is in the namespace of the parent, it can be called with a dot on a value of the child, and Lean passes the parent part for you.

```lean
def Item.isHeavy (item : Item) : Bool :=
  item.weight > 5

#eval pick.isHeavy  -- true
#eval chalk.isHeavy -- false
```

So a function that is written once for `Item` serves every structure that extends it.

## Extending a class

A type class is an interface: a list of methods that a type provides.
A class can extend another class, which means that it asks for everything that the parent asks for, and for some more.

```lean
class Named (α : Type) where
  name : α → String

class Priced (α : Type) extends Named α where
  price : α → Nat
```

Read `Priced` as: a type is `Priced` if it is `Named`, and has a price as well.
An instance of the child class provides the methods of both.

```lean
structure Gem where
  kind : String
  carats : Nat

instance : Priced Gem where
  name gem := gem.kind
  price gem := gem.carats * 100
```

This one instance does two jobs.

- A function that asks for `Priced` can use the methods of `Named` as well, because every `Priced` type has them.
- `Gem` can be used wherever a `Named` instance is asked for, although nobody wrote `instance : Named Gem`.

```lean
def priceTag [Priced α] (x : α) : String :=
  s!"{Named.name x}: {Priced.price x}"

def shout [Named α] (x : α) : String :=
  (Named.name x).toUpper

def ruby : Gem := { kind := "ruby", carats := 3 }

#eval priceTag ruby -- "ruby: 300"
#eval shout ruby    -- "RUBY"
```

`priceTag` only asks for `Priced`, and still calls `Named.name`.
`shout` only asks for `Named`, and still accepts a gem.

## Default methods

Often, one method of a class can be written with the help of the others, in a way that is right for most types.
A class can give such a method a **default implementation**, after `:=`.
The default is a function, and it may use the other methods of the class.

```lean
class Greeter (α : Type) where
  name : α → String
  greeting : α → String := fun x => s!"Hello, {name x}!"
```

An instance may now leave `greeting` out, and get the default.
It may also define `greeting` anyway, which is called **overriding** the default.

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

The guest gets the greeting that the class wrote, and the captain gets one of its own.

~~~~exercism/note
Defaults and `extends` work well together.
A parent class can declare the few methods that every type must write, and a child class can add methods with defaults that are built from them.
A new type then only writes the few, and gets the rest for free.
~~~~

## Not the inheritance of Python or Java

The word is the same, but two things that object-oriented languages attach to it are absent in Lean.

There is no subtyping.
A `Tool` is never accepted where an `Item` is expected, and a `List Item` cannot hold a `Tool`.
What it can hold is the item inside the tool.

```lean
def chest : List Item := [pick.toItem, chalk.toItem]

#eval chest.map label -- ["pick (6 stone)", "chalk (1 stone)"]
```

There is no overriding of functions on structures either.
Which function a call such as `pick.isHeavy` runs is decided from the types, when the code is compiled, and never from the value when the program runs.
Behavior that differs from type to type belongs in a type class, where each instance gives its own method, and where default methods can be overridden.

So Lean splits the two jobs of a class in those languages: structures inherit data, and type classes inherit behavior.

## Building a child from a parent

`Tool.mk` takes the parent as its first argument, so the anonymous constructor nests.
A child can also be built from a parent value that already exists, with `with`.

```lean
#check @Tool.mk -- Tool.mk : Item → Nat → Tool

def saw : Tool := ⟨⟨"saw", 2⟩, 9⟩

def toTool (item : Item) (uses : Nat) : Tool :=
  { item with uses := uses }

#eval (toTool { name := "axe" } 5).name -- "axe"
```

## Several parents

A structure can extend more than one structure, and gets the fields of all of them.

```lean
structure Fuel where
  oil : Nat
  deriving Repr

structure Lamp extends Item, Fuel where
  lit : Bool
  deriving Repr

def lantern : Lamp := { name := "lantern", oil := 3, lit := false }

#eval lantern.oil    -- 3
#eval lantern.toFuel -- { oil := 3 }
```

A class can do the same, and a class that only combines others needs no methods of its own.

```lean
class Weighed (α : Type) where
  weight : α → Nat

class Cargo (α : Type) extends Named α, Weighed α

instance : Cargo Item where
  name item := item.name
  weight item := item.weight

def manifest [Cargo α] (x : α) : String :=
  s!"{Named.name x}: {Weighed.weight x}"

#eval manifest pick.toItem -- "pick: 6"
```

## A coercion to the parent

If writing `.toItem` at every call becomes tiresome, a `Coe` instance lets Lean insert it.

```lean
instance : Coe Tool Item where
  coe tool := tool.toItem

#eval label pick -- "pick (6 stone)"
```

The tool is still converted: what `label` receives is an `Item`, and the field `uses` is left behind.
