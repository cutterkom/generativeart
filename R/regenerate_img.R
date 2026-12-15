#' Recreate an image
#'
#' Recreate an image from its logged formula and seed. Supply the original
#' coordinate system and colors to reproduce its appearance.
#' @param seed_to_recreate the seed of the original image that either put in as a numeric value or vector from "get_seed_from_logfile()"
#' @param polar logical should the plot have a polar coordinate system ("polar = TRUE") or a cartesian coordinate system ("polar = FALSE")
#' @param filetype set the file type for the image
#' @param ... Additional arguments passed to \code{\link{generate_plot}}, such
#'   as \code{color} and \code{background_color}.
#' @return an image as png
#' @seealso \code{\link{get_formula_from_logfile}} get the formula for recreation
#' @seealso \code{\link{get_seed_from_logfile}} get the seed, which is used as input
#' @export
#' @examples
#' \dontrun{
#' # After generating an image with the setup in the README:
#' seed <- tail(check_logfile_existence()$seed, 1L)
#' regenerate_img(seed, polar = FALSE, color = "navy", background_color = "gold")
#' }
#' @importFrom purrr map

regenerate_img <- function(seed_to_recreate, filetype = "png", polar = FALSE, ...) {
  formula <- get_formula_from_logfile(seed_to_recreate, filetype)
  seeds <- get_seed_from_logfile(seed_to_recreate)
  purrr::map(seeds, function(seed){
    set.seed(seed)
    file_name <- generate_filename(seed, filetype)
    logfile <- check_logfile_existence()
    logfile <- generate_logfile_entry(logfile, formula, seed, file_name)
    df <- generate_data(formula)
    plot <- generate_plot(df, file_name, polar, filetype, ...)
  })
}
