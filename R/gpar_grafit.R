#' Graphical parameters for grid figures
#'
#' Use `gpar_grafit()` as the `gp` argument of a grid grob or viewport to
#' match the typography and line styling of [theme_grafit()].
#'
#' @param role One of the following roles.
#'   * `"text"` for body text at the base size.
#'   * `"title"` for main titles.
#'   * `"strip"` for panel headings.
#'   * `"label"` for axis labels and secondary annotations.
#'   * `"legend"` for legend entries.
#'   * `"line"` for rules and connectors. This sets no text parameters.
#' @inheritParams theme_grafit
#' @param ... Named [grid::gpar()] parameters that override or extend the
#'   role defaults. Supply `fontsize` in points and `lwd` in grid line-width
#'   units. Set a parameter to `NULL` to inherit it from the viewport.
#' @return A [grid::gpar()] object.
#' @examples
#' grid::grid.newpage()
#' grid::grid.text("Survey coverage", y = 0.6,
#'                 gp = gpar_grafit("title", base_family = "sans"))
#' grid::grid.segments(0.3, 0.5, 0.7, 0.5, gp = gpar_grafit("line", lwd = 1))
#' grid::grid.text("28 species", y = 0.4,
#'                 gp = gpar_grafit("label", base_family = "sans"))
#' @export
gpar_grafit <- function(role = "text", base_size = 12, base_family = "Krub", ...) {
  roles <- c("text", "title", "strip", "label", "legend", "line")
  if (!is.character(role) || length(role) != 1L || !role %in% roles) {
    stop("`role` must be one of ", paste(roles, collapse = ", "), ".", call. = FALSE)
  }
  check_grafit_base(base_size, base_family)

  style <- grafit_style(base_size, base_family)
  text <- function(size = 1, color = style$ink, face = "plain") {
    list(fontfamily = style$base_family, fontsize = style$base_size * size,
         fontface = face, col = color, lineheight = style$line_height)
  }
  defaults <- switch(role,
    text = text(),
    title = text(style$title_size, face = style$heading_face),
    strip = text(style$strip_size, style$strip_color, style$heading_face),
    label = text(style$label_size, style$muted),
    legend = text(style$legend_size),
    # Convert only the default width, as ggplot2 does for its line grobs.
    line = list(col = style$ink, lwd = style$base_line_size * ggplot2::.pt,
                lineend = "butt")
  )

  overrides <- list(...)
  if (length(overrides) && (is.null(names(overrides)) ||
      any(!nzchar(names(overrides))) || anyDuplicated(names(overrides)))) {
    stop("Each parameter in `...` must have a unique name.", call. = FALSE)
  }
  # grid silently ignores unknown parameters, including 'color' and 'size'.
  valid <- c("col", "fill", "alpha", "lty", "lwd", "lex", "lineend", "linejoin",
             "linemitre", "fontsize", "cex", "fontfamily", "fontface", "lineheight", "font")
  unknown <- setdiff(names(overrides), valid)
  if (length(unknown)) {
    stop("Unknown grid parameter: ", paste(unknown, collapse = ", "), call. = FALSE)
  }
  # grid accepts 'font' as an alias but rejects both names together.
  if ("font" %in% names(overrides)) defaults$fontface <- NULL
  defaults[names(overrides)] <- overrides
  do.call(grid::gpar, defaults)
}
