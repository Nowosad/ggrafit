test_that("Krub is the default and font settings can be overridden", {
  expect_equal(theme_grafit()$text$family, "Krub")
  text <- theme_grafit(base_size = 14, base_family = "sans")$text
  expect_equal(text$family, "sans")
  expect_equal(text$size, 14)
})

test_that("both Krub weights are available", {
  fonts <- systemfonts::match_fonts("Krub", weight = c("normal", "bold"))
  info <- systemfonts::font_info(path = fonts$path)
  expect_equal(info$family, c("Krub", "Krub"))
  expect_equal(as.character(info$weight), c("normal", "bold"))
})

test_that("continuous color and fill use TealGrn", {
  theme <- theme_grafit()
  teal <- rcartocolor::carto_pal(name = "TealGrn")
  expect_equal(theme$palette.colour.continuous, teal)
  expect_equal(theme$palette.fill.continuous, teal)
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
