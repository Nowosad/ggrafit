test_that("Krub is the default and font settings can be overridden", {
  expect_equal(theme_grafit()$text$family, "Krub")
  text <- theme_grafit(base_size = 14, base_family = "sans")$text
  expect_equal(text$family, "sans")
  expect_equal(text$size, 14)
  expect_error(theme_grafit(base_size = 0), "base_size")
  expect_error(theme_grafit(base_family = NA_character_), "base_family")
})

test_that("typography scales with the base text, including later overrides", {
  ratios <- c(plot.title = 1.2, strip.text = 0.95, axis.text = 0.9,
              legend.title = 1, legend.text = 0.8)
  sizes <- function(theme) {
    vapply(names(ratios), function(name) {
      ggplot2::calc_element(name, theme)$size
    }, numeric(1))
  }

  theme <- theme_grafit(base_size = 10)
  expect_equal(sizes(theme), 10 * ratios)
  larger <- theme + ggplot2::theme(
    text = ggplot2::element_text(size = 14, family = "sans")
  )
  expect_equal(sizes(larger), 14 * ratios)
  for (name in names(ratios)) {
    expect_equal(ggplot2::calc_element(name, larger)$family, "sans")
  }
})

test_that("heading weights and neutral colors are preserved", {
  theme <- theme_grafit()
  expect_equal(ggplot2::calc_element("plot.title", theme)$face, "bold")
  expect_equal(ggplot2::calc_element("strip.text", theme)$face, "bold")
  expect_equal(ggplot2::calc_element("strip.text", theme)$colour, "#383D40FF")
  expect_equal(ggplot2::calc_element("axis.text", theme)$colour, "#5f6b73")
  expect_equal(ggplot2::calc_element("panel.grid.major", theme)$colour, "#EDEEECFF")
  expect_equal(ggplot2::calc_element("text", theme)$colour, "#22272b")
  expect_equal(ggplot2::calc_element("plot.background", theme)$fill, "#fffffd")
  expect_equal(ggplot2::calc_element("geom", theme)$accent, "#2f9bc1")
})

test_that("legend text respects a blank parent", {
  theme <- theme_grafit() + ggplot2::theme(text = ggplot2::element_blank())
  for (name in c("legend.title", "legend.text")) {
    expect_true(inherits(ggplot2::calc_element(name, theme), "element_blank"))
  }
})

test_that("both Krub weights are available", {
  fonts <- systemfonts::match_fonts("Krub", weight = c("normal", "bold"))
  info <- systemfonts::font_info(path = fonts$path)
  expect_equal(info$family, c("Krub", "Krub"))
  expect_equal(as.character(info$weight), c("normal", "bold"))
})

test_that("continuous color and fill use Emrld", {
  theme <- theme_grafit()
  emrld <- rcartocolor::carto_pal(name = "Emrld")
  expect_equal(theme$palette.colour.continuous, emrld)
  expect_equal(theme$palette.fill.continuous, emrld)
})

test_that("12 categories use Safe and 13 switch to Dynamic", {
  data <- data.frame(x = 1:13, y = c(1:12, 1))
  mapping <- ggplot2::aes(x, y, color = factor(x), fill = factor(y))
  plot <- ggplot2::ggplot(data, mapping) +
    ggplot2::geom_point(shape = 21) + theme_grafit()

  expect_warning(layer <- ggplot2::layer_data(plot), "Dynamic")
  expect_equal(layer$colour, grDevices::hcl.colors(13, "Dynamic"))
  safe <- rcartocolor::carto_pal(name = "Safe")
  expect_equal(layer$fill[1:4], safe[c(2, 7, 8, 5)])
  expect_setequal(layer$fill[1:12], safe)
})
