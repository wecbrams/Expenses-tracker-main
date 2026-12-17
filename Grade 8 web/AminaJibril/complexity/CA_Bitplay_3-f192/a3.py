"""
1) Add the file and topic details.
   a) Mention the file name as `03-sign-detect.py`.
   b) Mention the topic as "XOR for Sign Detection".
   c) Introduce the program as a way to detect whether two numbers have different signs.

2) Explain XOR sign detection.
   a) Pause before showing the examples.
   b) Explain that `n ^ m < 0` means the numbers have different signs.
   c) Show that XOR of two positive numbers gives a positive result.
   d) Show that XOR of a positive and negative number gives a negative result.

3) Show fixed examples.
   a) Print the result of `4 ^ 2`.
   b) Label it as same signs and positive.
   c) Print the result of `4 ^ -2`.
   d) Label it as different signs and negative.

4) Ask for a number.
   a) Ask the user to enter a number.
   b) Suggest example values like 5 or -3.
   c) Convert the input into an integer.

5) Ask for a prediction.
   a) Ask whether `n ^ -8` will be positive or negative.
   b) Store the user's guess.

6) Run the sign check.
   a) Pause before showing the result.
   b) Use the XOR operator `^` between the user's number and -8.
   c) Print the XOR result.

7) Display the final result.
   a) Print the expression using the user's number.
   b) Print the calculated XOR value.
   c) Show the user's original guess.
   d) Reinforce that XOR becomes negative when the signs are different.
"""