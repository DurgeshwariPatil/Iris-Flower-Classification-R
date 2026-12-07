install.packages("rpart")
install.packages("rpart.plot")
library(rpart)
library(rpart.plot)

# Set working directory
setwd("C:/Users/saipa/OneDrive/Desktop/Iris_Flower_Classification")

# Load preprocessed datasets
train_data <- readRDS("data/train_data.rds")
test_data <- readRDS("data/test_data.rds")

# Inspect datasets
str(train_data)
str(test_data)

# Check target variable
table(train_data$Species)
print(table(train_data$Species))

# Set reproducibility
set.seed(123)

# Build Decision Tree classification model
decision_tree_model <- rpart(
  Species ~ .,
  data = train_data,
  method = "class",
  control = rpart.control(
    cp = 0.01,
    minsplit = 10,
    maxdepth = 5
  )
)

# Display model summary
print(decision_tree_model)

rpart.plot(
  decision_tree_model,
  type = 2,
  extra = 104,
  fallen.leaves = TRUE,
  main = "Iris Species Classification - Decision Tree"
)

# Predict species using test data
dt_predictions <- predict(
  decision_tree_model,
  newdata = test_data,
  type = "class"
)

# Display predictions
print(dt_predictions)

# Compare actual and predicted values
comparison <- data.frame(
  Actual = test_data$Species,
  Predicted = dt_predictions
)

head(comparison, 10)

# Generate confusion matrix
confusion_matrix <- table(
  Actual = test_data$Species,
  Predicted = dt_predictions
)

print(confusion_matrix)

# Calculate accuracy
accuracy <- sum(
  diag(confusion_matrix)
) / sum(confusion_matrix)

print(paste("Decision Tree Accuracy:", round(accuracy * 100, 2), "%"))
# Load caret package
library(caret)

# Generate detailed confusion matrix
dt_evaluation <- confusionMatrix(
  data = dt_predictions,
  reference = test_data$Species
)

# Display evaluation results
print(dt_evaluation)
# Save Decision Tree model
saveRDS(
  decision_tree_model,
  "models/decision_tree_model.rds"
)

# Save evaluation results
write.csv(
  as.data.frame(dt_evaluation$byClass),
  "reports/decision_tree_class_metrics.csv"
)
# Extract feature importance
feature_importance <- decision_tree_model$variable.importance

# Convert into a data frame
importance_df <- data.frame(
  Feature = names(feature_importance),
  Importance = as.numeric(feature_importance)
)

# Sort by importance
importance_df <- importance_df[
  order(importance_df$Importance, decreasing = TRUE), ]

print(importance_df)
# Export feature importance
write.csv(
  importance_df,
  "reports/decision_tree_feature_importance.csv",
  row.names = FALSE
)
library(ggplot2)

importance_plot <- ggplot(
  importance_df,
  aes(x = reorder(Feature, Importance),
      y = Importance)
) +
  geom_col(fill = "steelblue") +
  coord_flip() +
  labs(
    title = "Feature Importance - Decision Tree",
    x = "Features",
    y = "Importance Score"
  ) +
  theme_minimal()

print(importance_plot)

ggsave(
  "visualizations/feature_importance.png",
  plot = importance_plot,
  width = 8,
  height = 5,
  dpi = 300
)
# Create model performance summary

model_summary <- data.frame(
  Model = "Decision Tree",
  Accuracy = round(
    sum(diag(confusion_matrix)) /
      sum(confusion_matrix) * 100, 2
  ),
  Kappa = round(dt_evaluation$overall["Kappa"], 2),
  Correct_Predictions = sum(
    diag(confusion_matrix)
  ),
  Total_Observations = sum(confusion_matrix)
)

print(model_summary)

write.csv(
  model_summary,
  "reports/model_performance_summary.csv",
  row.names = FALSE
)
rownames(model_summary) <- NULL
print(model_summary)

# Save Decision Tree visualization
png(
  "visualizations/decision_tree.png",
  width = 1200,
  height = 900,
  res = 150
)

rpart.plot(
  decision_tree_model,
  type = 2,
  extra = 104,
  fallen.leaves = TRUE,
  main = "Iris Species Classification - Decision Tree"
)

dev.off()
