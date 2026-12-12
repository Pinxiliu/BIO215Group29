# Generate independent test data using the model's feature names
test_data <- as.data.frame(
  matrix(
    rep(1, 6 * length(trained_models$features)),
    nrow = 6,
    ncol = length(trained_models$features)
  )
)

colnames(test_data) <- trained_models$features

test_that("Random Forest returns valid diagnosis classes", {
  result <- predict_cancer(test_data, model = "rf")

  expect_true(is.factor(result))
  expect_equal(length(result), nrow(test_data))
  expect_true(all(result %in% c("Benign", "Malignant")))
})

test_that("Logistic Regression returns valid diagnosis classes", {
  result <- predict_cancer(test_data, model = "logistic")

  expect_true(is.factor(result))
  expect_equal(length(result), nrow(test_data))
  expect_true(all(result %in% c("Benign", "Malignant")))
})

test_that("Both models return predictions for all samples", {
  rf_result <- predict_cancer(test_data, model = "rf")
  lr_result <- predict_cancer(test_data, model = "logistic")

  expect_equal(length(rf_result), length(lr_result))
})

test_that("Invalid input is rejected", {
  expect_error(
    predict_cancer(matrix(1:10, ncol = 2)),
    "Input must be a data.frame"
  )

  expect_error(
    predict_cancer(test_data, model = "invalid"),
    "Model must be either"
  )
})
