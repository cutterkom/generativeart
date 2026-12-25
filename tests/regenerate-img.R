library(generativeart)

if (capabilities("png")) {
  output_dir <- tempfile("generativeart-")
  dir.create(output_dir)
  IMG_PATH <- paste0(output_dir, "/")
  LOGFILE_PATH <- file.path(output_dir, "logfile.csv")
  formula <- list(
    x = quote(runif(1) * x_i^2 - sin(y_i^2)),
    y = quote(runif(1) * y_i^3 - cos(x_i^2))
  )
  point_color <- "#2455A4"
  background <- "#F0E2A9"

  set.seed(338)
  generate_img(formula, 1, color = point_color, background_color = background)
  log <- check_logfile_existence()
  original <- file.path(output_dir, tail(log$file_name, 1))
  original_md5 <- unname(tools::md5sum(original))
  stopifnot(!is.na(original_md5))

  regenerate_img(tail(log$seed, 1), color = point_color, background_color = background)
  log <- check_logfile_existence()
  regenerated <- file.path(output_dir, tail(log$file_name, 1))
  stopifnot(identical(original_md5, unname(tools::md5sum(regenerated))))

  regenerate_img(tail(log$seed, 1))
  log <- check_logfile_existence()
  default <- file.path(output_dir, tail(log$file_name, 1))
  default_md5 <- unname(tools::md5sum(default))
  stopifnot(!is.na(default_md5), !identical(original_md5, default_md5))

  # Several seeds: each image is recreated with its own logged formula.
  other <- list(x = quote(runif(1) * x_i), y = quote(y_i^2))
  set.seed(1)
  generate_img(other, 1)
  log <- check_logfile_existence()
  seeds <- c(log$seed[2], tail(log$seed, 1))
  stopifnot(setequal(get_seed_from_logfile(seeds), seeds))
  rows <- nrow(log)
  regenerate_img(seeds)
  added <- check_logfile_existence()[-seq_len(rows), ]
  logged <- log[match(added$seed, log$seed), ]
  stopifnot(setequal(added$seed, seeds),
            identical(added$formula_x, logged$formula_x),
            identical(added$formula_y, logged$formula_y))
}
