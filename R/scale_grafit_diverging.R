#' A diverging color scale centered on a reference value
#'
#' Uses the teal, cream, and orange anchors of the Geyser palette.
#' The midpoint stays cream even when the data range is asymmetric.
#' If all observed values are equal, the automatic limits span that value and
#' the midpoint, so only a value at the midpoint is cream.
#' Supply the same `limits` across plots to keep their colors comparable.
#' Use zero for residuals or one for ratios.
#' For positive ratios, `midpoint = 1` with `transform = "log2"` places
#' a halving and a doubling equally far from the center.
#'
#' @param aesthetics The aesthetic to map, usually `"fill"`, `"color"`
#'   or `c("fill", "color")`.
#' @param midpoint A single reference value in the original data units.
#'   It must be finite after transformation.
#' @param ... Additional arguments passed to [ggplot2::scale_fill_gradient2()],
#'   such as `name`, `limits`, `breaks`, `transform`, or `na.value`.
#'   The Geyser palette fixes `low`, `mid`, and `high`, so omit these arguments.
#' @return A continuous ggplot2 scale.
#' @examples
#' library(ggplot2)
#' ggplot(mtcars, aes(wt, mpg, color = mpg - mean(mpg))) +
#'   geom_point(size = 3) +
#'   scale_grafit_diverging("color", name = "Difference from mean mpg")
#' @export
scale_grafit_diverging <- function(aesthetics = "fill", midpoint = 0, ...) {
  cols <- rcartocolor::carto_pal(3, name = grafit_palettes$diverging)
  scale <- ggplot2::scale_fill_gradient2(
    low = cols[1], mid = cols[2], high = cols[3],
    midpoint = midpoint, aesthetics = aesthetics, ...
  )
  center <- scale$get_transformation()$transform(midpoint)
  if (!is.numeric(center) || length(center) != 1L || !is.finite(center)) {
    stop(
      "`midpoint` must be one finite number after transformation.",
      call. = FALSE
    )
  }

  # ggplot2 maps a zero-width range to cream regardless of the midpoint.
  scale$get_limits <- function(self) {
    parent <- ggplot2::ggproto_parent(ggplot2::ScaleContinuous, self)
    limits <- parent$get_limits()
    if (is.null(self$limits) && isTRUE(diff(limits) == 0)) {
      return(range(limits, center))
    }
    limits
  }
  scale
}

grafit_discrete <- function(n) {
  safe <- grafit_palettes$safe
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
