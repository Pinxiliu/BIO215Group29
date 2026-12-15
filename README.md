# BIO215 Group 29: Breast Cancer Classification

## Overview

BIO215Group29 is an R package for breast cancer classification using machine learning. It provides a prediction function based on two trained models: Random Forest and Ridge Logistic Regression.

The models were trained using the Wisconsin Diagnostic Breast Cancer (WDBC) dataset and use 30 numerical features extracted from digitised images of fine needle aspirates (FNA) of breast masses.

The package predicts whether a sample is classified as Benign or Malignant without requiring users to retrain the models.

## Installation

Install the package from GitHub using:

```r
install.packages("remotes")
remotes::install_github("Pinxiliu/BIO215Group29")
```

## Usage

Load the package:

```r
library(BIO215Group29)
```

The `predict_cancer()` function accepts a data frame containing the 30 required numerical features.

### Load the included example dataset

The package includes an example dataset containing six samples and all 30 required numerical features from the WDBC dataset.

```r
example_file <- system.file(
  "extdata",
  "example_input.csv",
  package = "BIO215Group29"
)

example_data <- read.csv(
  example_file,
  check.names = FALSE
)

dim(example_data)
```

The example dataset is provided for demonstrating the prediction function and is not intended for independent model performance evaluation.

### Random Forest

```r
predictions_rf <- predict_cancer(
  data = example_data,
  model = "rf"
)

predictions_rf
```

### Ridge Logistic Regression

```r
predictions_lr <- predict_cancer(
  data = example_data,
  model = "logistic"
)

predictions_lr
```

Both models return the following predicted classes for the included example dataset:

```text
Benign Benign Benign Malignant Malignant Malignant
```

The function returns a factor containing one predicted class per input sample, with levels `Benign` and `Malignant`.

### Default model

Random Forest is used by default when the model argument is omitted.

```r
predict_cancer(example_data)
```

### Use your own data

Users can also import their own CSV files containing the 30 required feature columns.

```r
your_data <- read.csv(
  "your_data.csv",
  check.names = FALSE
)

predict_cancer(your_data, model = "rf")

predict_cancer(your_data, model = "logistic")
```

Replace `your_data.csv` with the path to your input CSV file.

The argument `check.names = FALSE` preserves the original feature names, including spaces.

### Function arguments

| Argument | Description |
|:--|:--|
| `data` | A data frame containing the 30 required numerical features. |
| `model` | The prediction model: `"rf"` for Random Forest or `"logistic"` for Ridge Logistic Regression. The default is `"rf"`. |

Both models use a classification threshold of 0.5, with Malignant treated as the positive class.

### Input requirements

- Input must be a data frame.
- All 30 required feature columns must be present.
- Feature names must match those required by the trained models.
- Feature values must be numeric and finite.
- Additional columns are allowed and are ignored by the prediction function.
- Users should provide the original numerical features without applying external scaling.

The Random Forest model uses the original numerical features, while the Ridge Logistic Regression model automatically applies the preprocessing parameters obtained during model training.

### Function documentation

Detailed function documentation can be accessed in R using:

```r
?predict_cancer
```

The documented examples can also be executed using:

```r
example("predict_cancer")
```

## Model Performance

The models were evaluated using a held-out test set containing 170 samples.

| Metric | Random Forest | Ridge Logistic Regression |
|:--|--:|--:|
| Accuracy | 0.9588 | 0.9765 |
| AUROC | 0.9897 | 0.9951 |
| AUPRC | 0.9863 | 0.9929 |

Ridge Logistic Regression achieved higher performance across the three reported metrics on this test set.

These results represent performance on the original held-out test set and do not establish generalisability to independent populations or clinical settings.

## Shiny Application

The project also provides an interactive Shiny application for breast cancer prediction.

[Open the BIO215 Group 29 Shiny App](https://pdin.shinyapps.io/bio215-group29/)

## Data Source

[Wisconsin Diagnostic Breast Cancer Dataset (Kaggle)](https://www.kaggle.com/datasets/uciml/breast-cancer-wisconsin-data)

## Notes

This package is intended for educational and research purposes. Its predictions should not be used as a substitute for professional medical diagnosis.
