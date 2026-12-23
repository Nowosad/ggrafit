# Keep sizes relative so each graphics system can apply its own units.
grafit_style <- function(base_size, base_family) {
  list(
    base_size = base_size,
    base_family = base_family,
    line_height = 0.9,
    base_line_size = base_size / 22,
    heading_face = "bold",
    title_size = 1.2,
    strip_size = 0.95,
    label_size = 0.9,
    legend_title_size = 1,
    legend_size = 0.8,
    ink = "#22272b",
    paper = "#fffffd",
    accent = "#2f9bc1",
    muted = "#5f6b73",
    strip_color = "#383D40FF",
    grid_color = "#EDEEECFF"
  )
}

check_grafit_base <- function(base_size, base_family) {
  if (!is.numeric(base_size) || length(base_size) != 1L ||
      !is.finite(base_size) || base_size <= 0) {
    stop("`base_size` must be one positive finite number.", call. = FALSE)
  }
  if (!is.character(base_family) || length(base_family) != 1L || is.na(base_family)) {
    stop("`base_family` must be one non-missing string.", call. = FALSE)
  }
}

grafit_palettes <- list(
  # Include the 12th color, gray, which cols4all reserves for missing data.
  safe = rcartocolor::carto_pal(name = "Safe")[
    c(2, 7, 8, 5, 6, 4, 1, 9, 3, 11, 10, 12)
  ],
  sequential = "Emrld",
  diverging = "Geyser"
)