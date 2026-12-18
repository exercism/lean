# Instructions

The stair ends at a landing, and on the landing stands a guardian of brass and stone, a head taller than Tobin.
It does not fight: it asks its riddles aloud, listens, and counts the right answers.
Sefa wants to know exactly how it thinks before anyone opens their mouth, so you write its trial down as a program.
A trial is a list of riddles, each with its answer.

## 1. Ask a riddle

Define `ask`, an action with two parameters:

1. the number of the riddle,
2. the text of the riddle.

It prints the number, a dot, a space and the riddle, on one line.

```lean
#eval ask 1 "What is 2 + 2"                    -- 1. What is 2 + 2
#eval ask 7 "How many legs does a spider have" -- 7. How many legs does a spider have
```

## 2. Hear an answer

Define `readAnswer`, an action that reads one line from the standard input.
It returns the line without the spaces around it, in lower case.

| The traveler says | `readAnswer` returns |
| ----------------- | -------------------- |
| `  Clock `        | `"clock"`            |
| `4`               | `"4"`                |
| nothing           | `""`                 |

## 3. Check an answer

Define `checkAnswer`, a pure function with two parameters:

1. the expected answer,
2. the answer read with `readAnswer`.

It returns whether the answer is right, ignoring upper and lower case in the expected answer.

```lean
#eval checkAnswer "Clock" "clock" -- true
#eval checkAnswer "Clock" "glove" -- false
```

## 4. Run the trial

Define `runTrial`, an action that takes a list of riddles, each a pair of the riddle and its answer.
For each riddle, it:

1. asks the riddle,
2. reads the answer,
3. prints `Correct!` if the answer is right, or `Wrong, the answer was <answer>.` otherwise.

At the end, it prints `You scored <score> out of <riddles>.`, and returns the score.

For example, with two riddles, if the traveler says `4` and then `Glove`:

```text
1. What is 2 + 2
Correct!
2. What has hands but cannot clap
Wrong, the answer was Clock.
You scored 1 out of 2.
```
