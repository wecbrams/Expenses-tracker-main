# Program to find HCF/GCD
 
# Enter 2 numbers
numberLargest = int(input("Enter Largest number : "))
numberSmallest = int(input("Enter Smallest number : "))
mult= numberLargest*numberSmallest  
# Using Eucliden Algorithms  
while(numberSmallest):
  numberStore = numberSmallest
  numberSmallest = numberLargest % numberSmallest
  numberLargest = numberStore
 
print("HCF is : ",numberLargest)
lcm=mult/numberLargest
print("LCM is ",lcm)