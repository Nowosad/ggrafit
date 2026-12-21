test_that("grid text roles follow the corresponding ggplot2 elements", {
  expect_s3_class(gpar_grafit(), "gpar")
  expect_equal(gpar_grafit()$fontfamily, "Krub")
  expect_equal(gpar_grafit()$fontsize, 12)

  theme <- theme_grafit(base_size = 15, base_family = "sans")
  elements <- c(text = "text", title = "plot.title", strip = "strip.text",
                label = "axis.text", legend = "legend.text")
  for (role in names(elements)) {
    element <- ggplot2::calc_element(elements[[role]], theme)
    expected <- grid::gpar(
      fontfamily = element$family, fontsize = element$size, fontface = element$face,
      col = element$colour, lineheight = element$lineheight
    )
    gp <- gpar_grafit(role, base_size = 15, base_family = "sans")
    expect_equal(grid::textGrob("Example", gp = gp)$gp, expected, info = role)
  }
})

test_that("lines scale with the theme and leave text settings alone", {
  for (size in c(10, 14)) {
    line <- ggplot2::calc_element("line", theme_grafit(base_size = size))
    gp <- gpar_grafit("line", base_size = size)
    expected <- grid::gpar(col = line$colour, lwd = line$linewidth * ggplot2::.pt,
                           lineend = line$lineend)
    expect_equal(grid::segmentsGrob(gp = gp)$gp, expected)
  }
})

test_that("grid parameters override or extend the role defaults", {
  gp <- gpar_grafit("title", fontsize = 14, fontface = "plain",
                    col = c("red", "blue"), alpha = 0.6)
  expect_equal(gp$fontsize, 14)
  expect_equal(gp$font, grid::gpar(fontface = "plain")$font)
  expect_equal(gp$col, c("red", "blue"))
  expect_equal(gp$alpha, 0.6)
  expect_equal(gpar_grafit("title", font = 3)$font, 3L)
  expect_null(gpar_grafit("label", col = NULL)$col)
  expect_equal(gpar_grafit("line", lwd = 0.75)$lwd, 0.75)
})

test_that("invalid roles, base settings and parameter names fail clearly", {
  for (role in list("lab", "unknown", NA_character_, 1, c("title", "text"))) {
    expect_error(gpar_grafit(role), "role")
  }
  for (size in list(0, -1, NA_real_, Inf, c(10, 12), "12")) {
    expect_error(gpar_grafit(base_size = size), "base_size")
  }
  expect_error(gpar_grafit(base_family = NA_character_), "base_family")
  expect_error(gpar_grafit(base_family = c("sans", "serif")), "base_family")
  expect_error(gpar_grafit("text", 12, "sans", "red"), "unique name")
  expect_error(gpar_grafit(col = "red", col = "blue"), "unique name")
  expect_error(gpar_grafit(color = "red"), "Unknown grid parameter.*color")
  expect_error(gpar_grafit(alpha = 2), "alpha")
})
