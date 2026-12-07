# Iris Flower Classification Using R

## Project Overview
This project focuses on classifying Iris flower species using the Decision Tree machine learning algorithm in R. It uses flower measurements to predict whether a flower belongs to Setosa, Versicolor, or Virginica.

The project demonstrates data understanding, preprocessing, exploratory data analysis, model development, and performance evaluation.

## Objectives
- Understand and explore the Iris dataset.
- Perform data inspection and preprocessing.
- Analyze relationships between flower measurements.
- Develop a Decision Tree classification model.
- Evaluate model performance using classification metrics.
- Identify the most influential features.

## Dataset
The project uses the built-in Iris dataset available in R.

- **Total observations:** 150
- **Features:** 4 numerical measurements
- **Target variable:** Species
- **Classes:** Setosa, Versicolor, Virginica

### Features
- Sepal Length
- Sepal Width
- Petal Length
- Petal Width

## Tools and Technologies
- R Programming
- RStudio
- ggplot2
- caret
- rpart
- rpart.plot

## Project Workflow
1. Data Understanding and Inspection
2. Data Cleaning and Preprocessing
3. Exploratory Data Analysis (EDA)
4. Decision Tree Model Development
5. Model Evaluation
6. Feature Importance Analysis

## Model Performance

The Decision Tree model achieved **96.67% accuracy** on the test dataset.

| Evaluation Metric | Result |
|---|---:|
| Accuracy | 96.67% |
| Cohen's Kappa | 0.95 |
| Correct Predictions | 29 |
| Test Observations | 30 |

## Feature Importance

The model identified the following feature importance scores:

| Feature | Importance Score |
|---|---:|
| Petal Width | 72.48 |
| Petal Length | 69.64 |
| Sepal Length | 45.68 |
| Sepal Width | 26.40 |

Petal Width and Petal Length were the most influential features in the trained Decision Tree model.

## Visualizations

The project includes:
- Decision Tree visualization
- Feature Importance chart

Both visualizations are available in the `visualizations` folder.

## Key Findings
- The Decision Tree achieved 96.67% test accuracy.
- Petal measurements were more influential than sepal measurements in this model.
- Setosa was classified with perfect sensitivity.
- The model demonstrated strong classification performance across all three species.

## Project Structure

```text
Iris-Flower-Classification/
├── data/
├── scripts/
├── visualizations/
├── models/
├── reports/
└── README.md
```

## How to Run the Project
1. Clone or download this repository.
2. Open the project in RStudio.
3. Set the working directory to the project folder.
4. Install the required R packages if they are not already installed.
5. Run the scripts in sequence:
   - `01_Data_Understanding.R`
   - `02_Data_Preprocessing.R`
   - `03_Decision_Tree.R`

## Conclusion
This project demonstrates the application of a Decision Tree classification algorithm to the Iris dataset using R. The model achieved 96.67% accuracy, with petal measurements emerging as the most influential features.

The project provided practical experience in data preprocessing, exploratory data analysis, machine learning, and model evaluation.
