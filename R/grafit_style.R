# Keep sizes relative so each graphics system can apply its own units.
grafit_style <- function(base_size, base_family) {
  list(
    base_size = base_size,
    base_family = base_family,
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
