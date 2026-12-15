library(generativeart)

if (capabilities("png")) {
  root <- tempfile("generativeart-")
  dir.create(root)
  old_dir <- setwd(root)

  formula <- list(x = quote(x_i + y_i), y = quote(x_i - y_i))
  png_signature <- as.raw(c(137, 80, 78, 71, 13, 10, 26, 10))
  set.seed(147)

  for (images_dir in c(file.path(root, "absolute"), "relative")) {
    logs_dir <- paste0(images_dir, "-logs")
    IMG_PATH <- file.path(images_dir, "everything")
    LOGFILE_PATH <- file.path(logs_dir, "logfile.csv")
    setup_directories(images_dir, "everything", "handpicked", logs_dir)
    generate_img(formula, nr_of_img = 1)

    log <- read.delim(LOGFILE_PATH, stringsAsFactors = FALSE)
    image <- file.path(IMG_PATH, tail(log$file_name, 1))
    stopifnot(file.exists(image), identical(readBin(image, "raw", 8), png_signature))

    withCallingHandlers(
      setup_directories(images_dir, "everything", "handpicked", logs_dir),
      warning = function(w) stop(w)
    )
  }

  setwd(old_dir)
}
