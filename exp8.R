# Install packages if not already installed
# install.packages("readxl")
# install.packages("ggplot2")
# install.packages("tidyr")
# install.packages("dplyr")

# Load required libraries
library(readxl)
library(ggplot2)
library(tidyr)
library(dplyr)

# Step 1: Choose Excel file interactively
file_path <- file.choose()  # This will open a file browser window

# Step 2: Read the Excel file
erode_data <- read_excel(file_path)

# Step 3: Convert to long format for line graph
long_erode <- pivot_longer(erode_data,
                           cols = 2:5,  # Assuming columns: Pollution, Oxygen, Wind, Humidity
                           names_to = "Parameter",
                           values_to = "Value")

# Step 4: Line Graph for Environmental Parameters
ggplot(long_erode, aes(x = Parameter, y = Value, group = Location, color = Location)) +
  geom_line(linewidth = 1.2) +
  geom_point(size = 3) +
  ggtitle("Environmental Parameters in Erode - Line Graph") +
  xlab("Parameter") + ylab("Value") +
  theme_minimal()

# Step 5: Bar Graph for Average Values
erode_avg <- erode_data %>%
  mutate(Average = rowMeans(across(where(is.numeric))))

ggplot(erode_avg, aes(x = Location, y = Average, fill = Location)) +
  geom_bar(stat = "identity") +
  ggtitle("Average Environmental Index - Erode Locations") +
  xlab("Location") + ylab("Average Value") +
  theme_minimal()
