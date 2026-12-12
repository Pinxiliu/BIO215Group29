
# BIO215Group29

## Overview

BIO215Group29 is an R package for breast cancer classification using
machine learning. It provides two trained classification models: Random
Forest and Logistic Regression.

The models were trained using the Wisconsin Diagnostic Breast Cancer
dataset and use 30 numerical features extracted from breast cancer cell
nuclei to predict whether a sample is Benign or Malignant.

## Installation

Install the package from GitHub using:

``` r
install.packages("remotes")
remotes::install_github("Pinxiliu/BIO215Group29")
```

## Usage

Load the package:

``` r
library(BIO215Group29)
```

Prepare a data frame containing the 30 required numerical features. The
column names must match the features used by the trained models.

### Input Requirements

The input must be a data.frame containing all 30 required feature
columns. All feature columns must be numeric and contain finite values.
Additional columns are allowed and will be ignored.

Both models classify a sample as Malignant when its predicted
probability is greater than or equal to 0.5; otherwise, it is classified
as Benign.

For Random Forest predictions:

``` r
your_data <- read.csv("your_data.csv", check.names = FALSE)

predictions_rf <- predict_cancer(
  data = your_data,
  model = "rf"
)

print(predictions_rf)
```

For Logistic Regression predictions:

``` r
predictions_lr <- predict_cancer(
  data = your_data,
  model = "logistic"
)

print(predictions_lr)
```

The function returns predicted class labels: `Benign` or `Malignant`.

## Model Performance

Both models were evaluated on a held-out test set of 170 samples.

| Metric   | Random Forest | Logistic Regression |
|----------|--------------:|--------------------:|
| Accuracy |        0.9588 |              0.9765 |
| AUROC    |        0.9897 |              0.9951 |
| AUPRC    |        0.9863 |              0.9929 |

Logistic Regression achieved higher performance across the three
reported metrics on this test set.

## Shiny Application

An interactive web application is also available:

[Open the BIO215 Group 29 Shiny
App](https://pdin.shinyapps.io/bio215-group29/)

## Important Note

This package is intended for educational and research purposes only. Its
predictions should not be used as a substitute for professional medical
diagnosis. Further validation using independent datasets is required
before any clinical application.
