#' Outlier and Influence Check Using Cook's Distance
#'
#' Identifies influential observations in a linear
#' regression model using Cook's Distance.
#'
#' @param model A fitted linear model object.
#' @param influential_only Logical. If TRUE, only influential
#' observations are returned.
#'
#' @return A data frame containing observation number,
#' Cook's Distance, and influence flag.
#'
#' @importFrom stats cooks.distance
#' @export

outlier_check <- function(model, influential_only = FALSE){

  # Input validation
  if (!inherits(model, "lm")) {
    stop("model must be an object of class 'lm'")
  }

  cook <- cooks.distance(model)

  n <- length(cook)

  threshold <- 4 / n

  flag <- ifelse(
    cook > threshold,
    "Influential",
    "Not Influential"
  )

  result <- data.frame(
    Observation = seq_along(cook),
    Cooks_Distance = round(as.numeric(cook), 4),
    Flag = flag,
    row.names = NULL
  )

  if (influential_only) {
    result <- result[result$Flag == "Influential", ]
  }

  return(result)

}
