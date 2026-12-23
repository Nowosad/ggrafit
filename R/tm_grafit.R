#' A minimal style for static maps in tmap
#'
#' Add `tm_grafit()` to a map to match the titles, panel headings, legends
#' and credits to [theme_grafit()].
#' It sets a light background and removes the map, panel label and legend frames.
#'
#' Categorical scales use Safe for both `fill` and `col`.
#' With more than 12 categories, tmap repeats colors by default.
#' Sequential and ordinal scales use Emrld.
#' Diverging scales use Geyser.
#' tmap still chooses the scale type and class breaks.
#' For ordered factors, specify [tmap::tm_scale_ordinal()] to use Emrld.
#' To override a palette, set `values` in the layer's `fill.scale` or `col.scale`.
#'
#' Use [tmap::tm_title()] or [tmap::tm_legend()] to style a single component.
#' Add [tmap::tm_options()] after `tm_grafit()` to override map defaults.
#' Set label sizes for data layers and coordinate grids directly in
#' [tmap::tm_text()] and [tmap::tm_grid()].
#'
#' @param base_size Reference font size in points on a 12-point graphics
#'   device. tmap scales text relative to the device font size and may
#'   shrink components to fit the available space.
#' @inheritParams theme_grafit
#' @return A [tmap::tm_options()] layer for one map. Requires tmap 4.0 or later.
#' @examplesIf requireNamespace("tmap", quietly = TRUE, versionCheck = list(op = ">=", version = "4.0"))
#' tmap::tm_shape(tmap::World) +
#'   tmap::tm_polygons("life_exp", fill.legend = tmap::tm_legend(title = "Years")) +
#'   tmap::tm_title("Life expectancy") +
#'   tmap::tm_crs("auto") +
#'   tm_grafit(base_family = "sans")
#' @export
tm_grafit <- function(base_size = 12, base_family = "Krub") {
  check_grafit_base(base_size, base_family)
  if (!requireNamespace("tmap", quietly = TRUE) ||
      getNamespaceVersion("tmap") < numeric_version("4.0")) {
    stop("Install tmap 4.0 or later to use `tm_grafit()`.", call. = FALSE)
  }

  style <- grafit_style(base_size, base_family)
  # tmap uses relative text sizes. Its overall scale also resizes map symbols.
  size <- style$base_size / 12
  tmap::tm_options(
    values.var = grafit_tmap_palettes(),
    text.fontfamily = style$base_family, attr.color = style$ink,
    frame = FALSE, bg.color = style$paper, outer.bg.color = style$paper,
    title.size = size * style$title_size, title.fontface = style$heading_face,
    panel.label.size = size * style$strip_size,
    panel.label.fontface = style$heading_face, panel.label.color = style$strip_color,
    panel.label.frame = FALSE, panel.label.bg.color = style$paper,
    legend.title.size = size * style$legend_title_size,
    legend.text.size = size * style$legend_size,
    legend.frame = FALSE, legend.bg.color = style$paper,
    credits.size = size * style$label_size, credits.color = style$muted
  )
}

grafit_tmap_palettes <- function() {
  sequential <- paste0("carto.", tolower(grafit_palettes$sequential))
  palettes <- list(
    seq = sequential, ord = sequential,
    div = paste0("carto.", tolower(grafit_palettes$diverging)),
    unord = grafit_palettes$safe
  )

  # tmap replaces whole color entries, including variants such as fill.dots.
  values <- tmap::tmap_options("values.var")$values.var
  variants <- grep("^(fill|col)[.]", names(values), value = TRUE)
  colors <- c("fill", "col", variants)
  for (name in colors) {
    # tmap takes the first match, so put specific palettes before fact and num.
    other <- setdiff(names(values[[name]]), names(palettes))
    values[[name]] <- c(palettes, values[[name]][other])
  }
  values[colors]
}
