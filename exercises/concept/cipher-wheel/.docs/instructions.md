# Instructions

The rest of Ilva's journal is written in cipher.
Among the things you took from her desk is the tool she wrote it with: a brass wheel with the 26 letters of the alphabet around its edge, from `a` to `z`.
To encode a letter, you turn the wheel a number of steps forward and read the new letter.
After `z`, the wheel continues with `a` again.

The journal is long, so you rebuild the wheel in Lean, one character at a time.

## 1. Find a letter's position

The position of a letter on the wheel starts at `0` for `a` and ends at `25` for `z`.
Uppercase and lowercase letters have the same position.

Define `alphabetIndex`, a function that takes a letter.
It returns the letter's position on the wheel.

```lean
#eval alphabetIndex 'a' -- 0
#eval alphabetIndex 'e' -- 4
#eval alphabetIndex 'C' -- 2
```

## 2. Find the letter at a position

The wheel is a circle, so position `26` is `a` again, position `27` is `b`, and so on.

Define `letterAt`, a function that takes a position.
It returns the lowercase letter at that position on the wheel.

```lean
#eval letterAt 0  -- 'a'
#eval letterAt 25 -- 'z'
#eval letterAt 27 -- 'b'
```

## 3. Shift a letter

Define `shiftLetter`, a function with two parameters: a letter and a number of steps.
It returns the lowercase letter found by turning the wheel that many steps forward from the letter.

```lean
#eval shiftLetter 'a' 3 -- 'd'
#eval shiftLetter 'y' 3 -- 'b'
#eval shiftLetter 'M' 1 -- 'n'
```

## 4. Encode any character

Ilva's journal has more than lowercase letters.
Uppercase letters must stay uppercase after shifting.
Any character that is not a letter is left unchanged.

Define `encode`, a function with two parameters: a character and a number of steps.
It returns the encoded character.

```lean
#eval encode 'a' 3 -- 'd'
#eval encode 'Y' 3 -- 'B'
#eval encode '!' 3 -- '!'
```
