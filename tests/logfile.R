library(generativeart)

output_dir <- tempfile("generativeart-")
dir.create(output_dir)
IMG_PATH <- paste0(output_dir, "/")
LOGFILE_PATH <- file.path(output_dir, "logfile.csv")
stopifnot(file.create(LOGFILE_PATH))

formula <- list(x = quote(x_i + y_i), y = quote(x_i - y_i))
set.seed(246)
generate_img(formula, nr_of_img = 2, filetype = "pdf")

log <- read.delim(LOGFILE_PATH, stringsAsFactors = FALSE)
images <- log$file_name[!is.na(log$file_name)]
stopifnot(
  length(images) == 2,
  all(file.size(file.path(output_dir, images)) > 0)
)
