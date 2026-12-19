#' A minimal theme for scientific figures and maps
#'
#' Uses Safe for up to 12 categories and TealGrn for continuous values.
#' With more categories, the scale warns and uses the Dynamic palette from
#' [grDevices::hcl.colors()] for all categories.
#' These defaults apply to both color and fill.
#' For differences around a reference value, add [scale_grafit_diverging()].
#'
#' @param base_size Base font size in points.
#' @param base_family Font family. The bundled Krub fonts work with graphics
#'   devices that use systemfonts, such as `ragg::agg_png()`.
#'   Use `"sans"` with [grDevices::pdf()] or use [grDevices::cairo_pdf()]
#'   if Krub is installed on your system and available to Cairo.
#' @return A complete [ggplot2::theme()] object.
#' @examplesIf requireNamespace("spData", quietly = TRUE)
#' library(ggplot2)
#' coffee <- subset(spData::coffee_data, coffee_production_2017 >= 300)
#' ggplot(coffee, aes(
#'   x = coffee_production_2017,
#'   y = reorder(name_long, coffee_production_2017),
#'   fill = name_long
#' )) +
#'   geom_col(width = 0.75, show.legend = FALSE) +
#'   labs(title = "Coffee production in 2017", x = "Thousands of 60 kg bags",
#'        y = NULL) +
#'   theme_grafit(base_family = "sans")
#' @export
theme_grafit <- function(base_size = 12, base_family = "Krub") {
  continuous <- rcartocolor::carto_pal(name = "TealGrn")

  ggplot2::theme_minimal(
    base_size = base_size, base_family = base_family,
    ink = "#22272b", paper = "#fffffd", accent = "#2f9bc1"
  ) +
    ggplot2::theme(
      palette.color.discrete = grafit_discrete,
      palette.fill.discrete = grafit_discrete,
      palette.color.continuous = continuous,
      palette.fill.continuous = continuous,
      plot.title = ggplot2::element_text(face = "bold"),
      axis.text = ggplot2::element_text(
        color = "#5f6b73", size = ggplot2::rel(0.9)
      ),
      panel.grid.minor = ggplot2::element_blank(),
      panel.spacing = grid::unit(1.1, "lines"),
      strip.text = ggplot2::element_text(
        face = "bold", size = ggplot2::rel(0.95)
      ),
      strip.placement = "outside",
      legend.position = "top"
    )
}

grafit_discrete <- function(n) {
  safe <- rcartocolor::carto_pal(name = "Safe")
  if (n <= length(safe)) {
    return(safe[seq_len(n)])
  }

  warning(
    sprintf(
      "Safe supports up to %d categories. Using Dynamic for all %d categories.",
      length(safe), n
    ),
    call. = FALSE
  )
  grDevices::hcl.colors(n, palette = "Dynamic")
}
