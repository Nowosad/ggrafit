#' A minimal theme for scientific figures and maps
#'
#' Uses the Safe palette for up to 12 categories, starting with rose, teal,
#' and olive.
#' In grayscale, use line types or point shapes to distinguish teal and olive.
#' With more categories, the scale warns and uses the Dynamic palette from
#' [grDevices::hcl.colors()] for all categories.
#' Continuous values use Emrld.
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
#'   fill = name_long)) +
#'   geom_col(width = 0.75, show.legend = FALSE) +
#'   labs(title = "Coffee production in 2017", x = "Thousands of 60 kg bags",
#'        y = NULL) +
#'   theme_grafit(base_family = "sans")
#' @export
theme_grafit <- function(base_size = 12, base_family = "Krub") {
  style <- grafit_style(base_size, base_family)
  continuous <- rcartocolor::carto_pal(name = grafit_palettes$sequential)

  ggplot2::theme_minimal(
    base_size = style$base_size, base_family = style$base_family,
    base_line_size = style$base_line_size,
    ink = style$ink, paper = style$paper, accent = style$accent
  ) +
    ggplot2::theme(
      palette.color.discrete = grafit_discrete,
      palette.fill.discrete = grafit_discrete,
      palette.color.continuous = continuous,
      palette.fill.continuous = continuous,
      text = ggplot2::element_text(
        lineheight = style$line_height, inherit.blank = TRUE
      ),
      plot.title = ggplot2::element_text(
        face = style$heading_face, size = ggplot2::rel(style$title_size)
      ),
      axis.text = ggplot2::element_text(
        color = style$muted, size = ggplot2::rel(style$label_size)
      ),
      panel.grid = ggplot2::element_line(
        color = style$grid_color, inherit.blank = TRUE
      ),
      panel.grid.minor = ggplot2::element_blank(),
      panel.spacing = grid::unit(1.1, "lines"),
      strip.text = ggplot2::element_text(
        face = style$heading_face, color = style$strip_color,
        size = ggplot2::rel(style$strip_size)
      ),
      strip.placement = "outside",
      legend.title = ggplot2::element_text(
        size = ggplot2::rel(style$legend_title_size), inherit.blank = TRUE
      ),
      legend.text = ggplot2::element_text(
        size = ggplot2::rel(style$legend_size), inherit.blank = TRUE
      ),
      legend.position = "top"
    )
}
