# Instructions

Your class is having a quiz night, and you are writing the program that runs it at the terminal.
A quiz is a list of questions, each with its answer.

## 1. Ask a question

Define `ask`, an action with two parameters:

1. the number of the question,
2. the text of the question.

It prints the number, a dot, a space and the question, on one line.

```lean
#eval ask 1 "What is 2 + 2" -- 1. What is 2 + 2
#eval ask 7 "How many legs does a spider have" -- 7. How many legs does a spider have
```

## 2. Read an answer

Define `readAnswer`, an action that reads one line from the standard input.
It returns the line without the spaces around it, in lower case.

| The user types | `readAnswer` returns |
| -------------- | -------------------- |
| `  Paris `     | `"paris"`            |
| `4`            | `"4"`                |
| nothing        | `""`                 |

## 3. Check an answer

Define `checkAnswer`, a pure function with two parameters:

1. the expected answer,
2. the answer read with `readAnswer`.

It returns whether the answer is right, ignoring upper and lower case in the expected answer.

```lean
#eval checkAnswer "Paris" "paris" -- true
#eval checkAnswer "Paris" "lyon"  -- false
```

## 4. Run the quiz

Define `runQuiz`, an action that takes a list of questions, each a pair of the question and its answer.
For each question, it:

1. asks the question,
2. reads the answer,
3. prints `Correct!` if the answer is right, or `Wrong, the answer was <answer>.` otherwise.

At the end, it prints `You scored <score> out of <questions>.`, and returns the score.

For example, with two questions, if the user types `4` and then `Lyon`:

```text
1. What is 2 + 2
Correct!
2. What is the capital of France
Wrong, the answer was Paris.
You scored 1 out of 2.
```
