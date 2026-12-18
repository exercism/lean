# Instructions

The Arbiter obeys phrases of command, which the Builders called spells, and Ilva has filled a whole book with the ones she worked out.
Speaking them one at a time is slow, and the two of you have a long way home and a great deal to ask.
So you give the book a small language of its own, as your last entry in the journal of this expedition.
A spell is a `String`.

The exercise file holds a placeholder for each of the last three spells, which stands for the spell `"an unwritten spell"`.
When you reach the task of a spell, replace its placeholder with your own declaration.

## 1. Double a spell

Declare a macro `twice! s` that stands for the spell `s` followed by itself.
Its argument is a term at precedence `max`.

```lean
#eval twice! "abra"        -- "abraabra"
#eval twice! ("ka" ++ "-") -- "ka-ka-"
```

## 2. Chant several spells

In place of its placeholder, declare the syntax `chant[s₁, s₂, …]`, for any number of spells, and the rules that expand it.
A chant is each spell followed by `!`, separated by spaces.
An empty chant is the empty string.

```lean
#eval chant["fire", "ice", "wind"] -- "fire! ice! wind!"
#eval chant[]                      -- ""
```

## 3. Repeat a spell

In place of its placeholder, declare the syntax `repeat! n s`, where `n` is a number literal and `s` a term at precedence `max`, and the rules that expand it.
It stands for the spell `s`, `n` times in a row.
The Arbiter does not accept more than `5` repetitions, so a larger number is an error with the message `"too much magic"`.

```lean
#eval repeat! 3 "ho" -- "hohoho"
#eval repeat! 0 "ho" -- ""
```

## 4. Hold a spell back

In place of its placeholder, declare a macro `unless! c then a else b`, where `c`, `a` and `b` are terms.
It stands for the spell `a`, unless the condition `c` holds, in which case it stands for `b`.

```lean
#eval unless! 1 > 2 then "cast" else "wait" -- "cast"
#eval unless! 2 > 1 then "cast" else "wait" -- "wait"
```
