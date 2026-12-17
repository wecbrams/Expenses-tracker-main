"""
1) Add the file and topic details.
   a) Mention the file name as `01-n-and-n1.py`.
   b) Mention the topic as "The n & (n-1) Trick, Power of 2 - Bitwise Check".
   c) Introduce the program as a way to clear the rightmost set bit.

2) Demonstrate the `n & (n-1)` trick.
   a) Pause the program before showing the example.
   b) Show how `12 & 11` clears the rightmost set bit.
   c) Print the decimal and binary result.
   d) Show another example using `8 & 7`.

3) Ask for a number.
   a) Ask the user to enter a number.
   b) Suggest example values like 4 or 6.
   c) Convert the input into an integer.

4) Ask for a prediction.
   a) Ask whether the number is a power of 2.
   b) Store the user's guess.

5) Check power of 2.
   a) Pause before running the check.
   b) Check that the number is greater than 0.
   c) Use `(n & (n - 1)) == 0` to check if only one bit is ON.
   d) Print whether the number is a power of 2.

6) Display the final result.
   a) Print the number.
   b) Print its binary form using `bin(n)[2:]`.
   c) Show the user's original guess.
"""