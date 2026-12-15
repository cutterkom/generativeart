#' Check, if a logfile exists
#'
#' Loads a nonempty logfile or initializes a new log data frame.
#' @return a data frame
#' @seealso \code{\link{generate_logfile_entry}} get the data to be logged
#' @export
#' @examples
#' \dontrun{
#' # Set LOGFILE_PATH as shown in the README.
#' check_logfile_existence()
#' }

check_logfile_existence <- function() {
  if (file.exists(LOGFILE_PATH) && !isTRUE(file.size(LOGFILE_PATH) == 0)) {
    print("load logfile")
    logfile <- read.csv(LOGFILE_PATH, sep = "\t", stringsAsFactors = F)
  } else {
    print("create logfile")
    logfile <- data.frame(file_name = NA, seed = NA, formula_x = NA, formula_y = NA)
  }
}
