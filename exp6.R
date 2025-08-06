# Create a data frame with student names and marks
student_data <- data.frame(
  student = c("Alice", "Bob", "Charlie", "David", "Eva"),
  maths = c(85, 90, 78, 92, 88),
  science = c(80, 89, 85, 95, 90),
  english = c(78, 82, 88, 91, 84)
)

# Print the data frame
print(student_data)

### ---------------- Line Graph ---------------- ###
# Line graph of all subjects per student
# First, convert data to matrix for line plot
marks_matrix <- t(as.matrix(student_data[, 2:4]))  # transpose for line graph
colnames(marks_matrix) <- student_data$student

# Line plot
matplot(marks_matrix, type = "l", lty = 1, col = 1:3,
        xlab = "Subjects", ylab = "Marks",
        main = "Student Marks - Line Graph",
        xaxt = "n")

# Set subject labels
axis(1, at = 1:3, labels = c("Maths", "Science", "English"))

# Add legend
legend("bottomright", legend = student_data$student, col = 1:5, lty = 1, cex = 0.8)

