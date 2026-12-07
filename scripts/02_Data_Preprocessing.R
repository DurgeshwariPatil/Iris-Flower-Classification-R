# --------------------------------
# IRIS FLOWER CLASSIFICATION
# Phase 2: Data Preprocessing
# --------------------------------

# Import the dataset
iris_data <- read.csv("data/iris_dataset.csv")

# Convert Species into a factor
iris_data$Species <- as.factor(iris_data$Species)

# Inspect the dataset
str(iris_data)

# Display first six observations
head(iris_data)

# Check dimensions
dim(iris_data)


# Select only numerical variables
numeric_data <- iris_data[, 1:4]

# Calculate Q1, Q3 and IQR for each variable
outlier_summary <- data.frame(
  Variable = names(numeric_data),
  Q1 = sapply(numeric_data, quantile, probs = 0.25),
  Q3 = sapply(numeric_data, quantile, probs = 0.75),
  IQR = sapply(numeric_data, IQR)
)

# Calculate lower and upper limits
outlier_summary$Lower_Limit <-
  outlier_summary$Q1 - 1.5 * outlier_summary$IQR

outlier_summary$Upper_Limit <-
  outlier_summary$Q3 + 1.5 * outlier_summary$IQR

# Display the summary
print(outlier_summary)


# Identify potential outliers in each numerical feature

outlier_count <- sapply(
  numeric_data,
  function(x) {
    Q1 <- quantile(x, 0.25)
    Q3 <- quantile(x, 0.75)
    IQR_value <- IQR(x)
    
    lower <- Q1 - 1.5 * IQR_value
    upper <- Q3 + 1.5 * IQR_value
    
    sum(x < lower | x > upper)
  }
)

print(outlier_count)


library(tidyr)
library(ggplot2)

iris_long <- pivot_longer(
  iris_data,
  cols = 1:4,
  names_to = "Feature",
  values_to = "Value"
)

ggplot(iris_long, aes(x = Feature, y = Value)) +
  geom_boxplot(fill = "skyblue", color = "black") +
  labs(
    title = "Boxplot Analysis of Iris Features",
    x = "Numerical Features",
    y = "Measurement (cm)"
  ) +
  theme_minimal()

# Calculate Pearson correlation matrix
correlation_matrix <- cor(
  numeric_data,
  method = "pearson"
)

# Display correlation matrix
print(round(correlation_matrix, 3))


# Convert correlation matrix into long format
correlation_data <- as.data.frame(
  as.table(correlation_matrix)
)

# Create correlation heatmap
ggplot(
  correlation_data,
  aes(
    x = Var1,
    y = Var2,
    fill = Freq
  )
) +
  geom_tile(color = "white") +
  geom_text(
    aes(label = round(Freq, 2)),
    size = 4
  ) +
  scale_fill_gradient2(
    low = "blue",
    mid = "white",
    high = "red",
    midpoint = 0,
    limits = c(-1, 1)
  ) +
  labs(
    title = "Correlation Heatmap of Iris Features",
    x = "",
    y = "",
    fill = "Correlation"
  ) +
  theme_minimal() +
  theme(
    axis.text.x = element_text(
      angle = 45,
      hjust = 1
    )
  )
install.packages("caret")
library(caret)

# Set seed for reproducibility
set.seed(123)

# Perform stratified 80:20 train-test split
train_index <- createDataPartition(
  iris_data$Species,
  p = 0.80,
  list = FALSE
)

# Create training dataset
train_data <- iris_data[train_index, ]

# Create testing dataset
test_data <- iris_data[-train_index, ]

# Check dimensions
dim(train_data)
dim(test_data)

# Check species distribution
table(train_data$Species)
table(test_data$Species)


# Calculate mean of each feature
train_means <- sapply(
  train_data[, 1:4],
  mean
)

# Calculate standard deviation
train_sds <- sapply(
  train_data[, 1:4],
  sd
)

# Display scaling parameters
print(train_means)
print(train_sds)


# Standardize training features
train_scaled <- as.data.frame(
  scale(
    train_data[, 1:4],
    center = train_means,
    scale = train_sds
  )
)

# Standardize testing features using training parameters
test_scaled <- as.data.frame(
  scale(
    test_data[, 1:4],
    center = train_means,
    scale = train_sds
  )
)

# Add target variable
train_scaled$Species <- train_data$Species
test_scaled$Species <- test_data$Species

# Check means of scaled training features
sapply(train_scaled[, 1:4], mean)

# Check standard deviations
sapply(train_scaled[, 1:4], sd)


# Save original training and testing datasets
saveRDS(train_data, "data/train_data.rds")
saveRDS(test_data, "data/test_data.rds")

# Save scaled datasets for KNN
saveRDS(train_scaled, "data/train_scaled.rds")
saveRDS(test_scaled, "data/test_scaled.rds")

# Also export CSV copies
write.csv(train_scaled, "data/train_scaled.csv",
          row.names = FALSE)

write.csv(test_scaled, "data/test_scaled.csv",
          row.names = FALSE)

# Verify saved files
list.files("data")

