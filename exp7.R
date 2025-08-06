install.packages("ggplot2")
library(ggplot2)

student_data <- data.frame(
  student = c("Alice", "Bob", "Charlie", "David", "Eva"),
  maths = c(85, 90, 78, 92, 88),
  science = c(80, 89, 85, 95, 90),
  english = c(78, 82, 88, 91, 84)
)

ggplot2(long_data, aes(x = subject, y = marks, group = student, color = student)) +
  geom_line(size = 1.2) +
  geom_point(size = 3) +
  ggtitle("Line Graph: Student Marks Across Subjects") +
  xlab("Subject") + ylab("Marks") +
  theme_minimal()
# Calculate average marks
student_data$average <- rowMeans(student_data[, 2:4])

# Plot
ggplot2(student_data, aes(x = student, y = average, fill = student)) +
  geom_bar(stat = "identity") +
  ggtitle("Bar Graph: Average Marks per Student") +
  xlab("Student") + ylab("Average Marks") +
  theme_minimal()
