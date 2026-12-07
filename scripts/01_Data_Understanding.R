# Set project working directory

setwd("C:/Users/saipa/OneDrive/Desktop/Iris_Flower_Classification")
# Verify working directory

getwd()
# Load built-in Iris dataset
data("iris")

# Create a working copy
iris_data <- iris

# View dataset
View(iris_data)

# First 6 observations
head(iris_data)

# Dataset dimensions
dim(iris_data)

# Dataset structure
str(iris_data)

# Column names
colnames(iris_data)

write.csv(
  iris_data,
  "data/iris_dataset.csv",
  row.names = FALSE
)
# Descriptive statistics
summary(iris_data)
sapply(iris_data[1:4], mean)
sapply(iris_data[1:4], median)
sapply(iris_data[1:4], sd)
sapply(iris_data[1:4], var)

# Count observations per species
table(iris_data$Species)

# Calculate species percentages
prop.table(table(iris_data$Species)) * 100

# Create species frequency plot

library(ggplot2)

ggplot(iris_data, aes(x = Species, fill = Species)) +
  geom_bar() +
  labs(
    title = "Distribution of Iris Species",
    x = "Species",
    y = "Frequency"
  ) +
  theme_minimal() +
  theme(legend.position = "none")

# Missing values in each column
colSums(is.na(iris_data))

# Total missing values
sum(is.na(iris_data))

# Duplicate observations
sum(duplicated(iris_data))

# Unique values in each column
sapply(iris_data, function(x) length(unique(x)))

# Data types
sapply(iris_data, class)

# Identify duplicate rows
iris_data[duplicated(iris_data), ]

# Display original and duplicate observations
iris_data[
  duplicated(iris_data) |
    duplicated(iris_data, fromLast = TRUE),
]

# Create dataset overview

dataset_overview <- data.frame(
  
  Variable = names(iris_data),
  
  Data_Type = sapply(
    iris_data, class
  ),
  
  Unique_Values = sapply(
    iris_data,
    function(x) length(unique(x))
  ),
  
  Missing_Values = colSums(
    is.na(iris_data)
  )
)

# Display dataset overview

print(dataset_overview)

write.csv(
  iris_data,
  "data/iris_dataset.csv",
  row.names = FALSE
)
write.csv(
  dataset_overview,
  "reports/dataset_overview.csv",
  row.names = FALSE
)
