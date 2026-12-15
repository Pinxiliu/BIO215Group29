#' Predict breast cancer diagnosis
#'
#' @description
#' Classifies breast masses as benign or malignant using a
#' pre-trained Random Forest or Ridge Logistic Regression model.
#' Both models were trained on the Wisconsin Diagnostic Breast
#' Cancer (WDBC) dataset using 30 numerical features describing
#' cell nucleus morphology.
#'
#' @param data A data.frame containing all 30 required numeric
#'   feature columns. Column names must match the features used
#'   during model training. All required feature values must be
#'   numeric and finite, without missing values, NaN or Inf.
#'   Additional columns are ignored, and the required columns
#'   are automatically arranged in the correct order.
#' @param model A character string specifying the prediction
#'   model. Choose \code{"rf"} for Random Forest or
#'   \code{"logistic"} for Ridge Logistic Regression.
#'   The default is \code{"rf"}.
#'
#' @return A factor containing one predicted class per input row,
#'   with levels \code{"Benign"} and \code{"Malignant"}.
#'   Predictions are returned in the same order as the input rows.
#'
#' @details
#' The Random Forest model uses the original numerical features.
#' The Ridge Logistic Regression model applies the centering
#' and scaling parameters estimated from the training dataset
#' before prediction.
#'
#' Both models use a probability threshold of 0.5, with
#' Malignant treated as the positive class. Probabilities
#' greater than or equal to 0.5 are classified as Malignant;
#' otherwise, the sample is classified as Benign.
#'
#' The trained models and preprocessing objects are included
#' internally in the package. Users do not need to retrain
#' the models before making predictions.
#'
#' This function is intended for educational and research
#' purposes and should not be used as a substitute for
#' professional medical diagnosis.
#'
#' @examples
#' # Load the example dataset included in the package
#' example_file <- system.file(
#'   "extdata", "example_input.csv",
#'   package = "BIO215Group29"
#' )
#'
#' example_data <- read.csv(example_file, check.names = FALSE)
#'
#' # Predict using Random Forest
#' predict_cancer(example_data, model = "rf")
#'
#' # Predict using Logistic Regression
#' predict_cancer(example_data, model = "logistic")
#'
#' # Use the default Random Forest model
#' predict_cancer(example_data)
#'
#' @importFrom stats predict
#' @import caret
#' @import glmnet
#' @import randomForest
#' @export
predict_cancer <- function(data, model = "rf") {

  # Check input type
  if (!is.data.frame(data)) {
    stop("Input must be a data.frame.")
  }

  # Check model choice
  if (length(model) != 1 ||
      !model %in% c("rf", "logistic")) {
    stop("Model must be either 'rf' or 'logistic'.")
  }

  # Check required features
  required_features <- trained_models$features

  missing_features <- setdiff(
    required_features,
    colnames(data)
  )

  if (length(missing_features) > 0) {
    stop(
      "Missing required features: ",
      paste(missing_features, collapse = ", ")
    )
  }

  # Extract features in the correct order
  x <- data[, required_features, drop = FALSE]

  # Check numeric values
  if (!all(vapply(x, is.numeric, logical(1)))) {
    stop("All feature columns must be numeric.")
  }

  if (any(!is.finite(as.matrix(x)))) {
    stop("Input features must contain only finite values.")
  }

  # Random Forest prediction
  if (model == "rf") {

    probabilities <- stats::predict(
      trained_models$rf,
      newdata = x,
      type = "prob"
    )[, trained_models$positive]

  } else {

    # Apply training-set scaling parameters
    x_scaled <- predict(
      trained_models$scaler,
      newdata = x
    )

    probabilities <- stats::predict(
      trained_models$logistic,
      newx = as.matrix(x_scaled),
      s = "lambda.min",
      type = "response"
    )

    probabilities <- as.numeric(probabilities)
  }

  # Convert probabilities into class labels
  predictions <- ifelse(
    probabilities >= 0.5,
    trained_models$positive,
    trained_models$negative
  )

  factor(
    predictions,
    levels = c(
      trained_models$negative,
      trained_models$positive
    )
  )
}
