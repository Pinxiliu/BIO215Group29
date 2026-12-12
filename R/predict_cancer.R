#' Predict breast cancer diagnosis
#'
#' Predicts breast cancer diagnosis using a Random Forest
#' or Logistic Regression model.
#'
#' @param data A data.frame containing the 30 required numeric features.
#' @param model Model to use. Choose either "rf" or "logistic".
#'
#' @return A factor containing predicted classes: "Benign" or "Malignant".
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
