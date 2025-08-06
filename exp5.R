# Create a data frame with student names and marks
student_data <- data.frame(
  student = c("Alice", "Bob", "Charlie", "David", "Eva"),
  maths = c(85, 90, 78, 92, 88),
  science = c(80, 89, 85, 95, 90),
  english = c(78, 82, 88, 91, 84)
)

# Print the data frame
print(student_data)

# Scatter plot: Maths vs Science
plot(
  student_data$maths,
  student_data$science,
  main = "Maths vs Science Scores",
  xlab = "Maths Marks",
  ylab = "Science Marks",
  pch = 19,              # solid circles
  col = "blue"           # point color
)

# Add student names as labels
text(
  student_data$maths,
  student_data$science,
  labels = student_data$student,
  pos = 4,               # position text to the right of point
  cex = 0.8,             # text size
  col = "darkred"
)
