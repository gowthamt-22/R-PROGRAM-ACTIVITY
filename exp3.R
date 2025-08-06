# Input number
num <- as.numeric(readline(prompt = "Enter a number: "))

# Check and print result
if (num > 0) {
  print("The number is positive")
} else if (num < 0) {
  print("The number is negative")
} else {
  print("The number is zero")
}
