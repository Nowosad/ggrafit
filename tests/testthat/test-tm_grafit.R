test_that("the tmap style applies to one map and preserves scale types", {
  skip_if_not_installed("tmap", "4.0")
  before <- tmap::tmap_options()
  mode <- getOption("tmap.mode")
  layer <- tm_grafit()

  expect_s3_class(layer, "tmap")
  expect_identical(tmap::tmap_options(), before)
  expect_identical(getOption("tmap.mode"), mode)
  opts <- layer[[1L]]
  expect_equal(opts$text.fontfamily, "Krub")
  expect_equal(opts$attr.color, gpar_grafit()$col)
  expect_equal(opts$bg.color, theme_grafit()$plot.background$fill)
  expect_false(opts$frame)
  expect_false(opts$legend.frame)
  expect_false(opts$panel.label.frame)
  expect_false(any(c("scale", "scales.var", "legend.position", "inner.margins",
                     "outer.margins") %in% names(opts)))
  expect_equal(opts$values.var$fill$seq, "carto.emrld")
  expect_equal(opts$values.var$col$div, "carto.geyser")
  expect_equal(opts$values.var$fill$unord, grafit_discrete(12))
})

test_that("tmap typography follows the shared size and color hierarchy", {
  skip_if_not_installed("tmap", "4.0")
  opts <- tm_grafit(base_size = 10, base_family = "sans")[[1L]]
  expect_equal(opts$text.fontfamily, "sans")
  expect_equal(opts$title.fontface, "bold")
  expect_equal(opts$panel.label.fontface, "bold")
  expect_equal(opts$panel.label.color, gpar_grafit("strip")$col)
  expect_equal(opts$credits.color, gpar_grafit("label")$col)
  expect_equal(12 * opts$title.size, gpar_grafit("title", 10)$fontsize)
  expect_equal(12 * opts$panel.label.size, gpar_grafit("strip", 10)$fontsize)
  expect_equal(12 * opts$legend.title.size, 10)
  expect_equal(12 * opts$legend.text.size, gpar_grafit("legend", 10)$fontsize)
  expect_equal(12 * opts$credits.size, gpar_grafit("label", 10)$fontsize)
})

test_that("a map can override the title and frame", {
  skip_if_not_installed("tmap", "4.0")
  grDevices::pdf(NULL)
  on.exit(grDevices::dev.off())
  map <- tmap::tm_shape(tmap::NLD_prov) + tmap::tm_borders() +
    tmap::tm_title("Provinces", size = 0.8) +
    tm_grafit(base_family = "sans") + tmap::tm_layout(frame = TRUE)
  grob <- tmap::tmap_grob(map)
  title <- grid::getGrob(grob, "GRID.text", grep = TRUE)
  expect_equal(title$label, "Provinces")
  expect_equal(title$gp$fontfamily, "sans")
  expect_equal(title$gp$cex, 0.8)
})

test_that("invalid map font settings fail clearly", {
  expect_error(tm_grafit(base_size = 0), "base_size")
  expect_error(tm_grafit(base_family = NA_character_), "base_family")
})
