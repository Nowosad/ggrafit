geyser <- rcartocolor::carto_pal(3, "Geyser")

test_that("explicit limits preserve the midpoint on an asymmetric scale", {
  scale <- scale_grafit_diverging(limits = c(-2, 6))
  scale$train(2)
  expect_equal(scale$aesthetics, "fill")
  expect_equal(scale$rescale(c(-2, 0, 2)), c(1 / 3, 1 / 2, 2 / 3))
})

test_that("constant values below, at, and above zero keep their colors", {
  for (i in 1:3) {
    x <- c(-5, 0, 5)[i]
    scale <- scale_grafit_diverging(na.value = "gray80")
    scale$train(c(x, x, NA_real_))
    expect_equal(scale$get_limits(), range(0, x))
    expect_equal(scale$map(c(x, NA_real_)), c(geyser[i], "gray80"))
  }
})

test_that("log ratios share a midpoint of one for color and fill", {
  scale <- scale_grafit_diverging(
    c("color", "fill"), midpoint = 1, transform = "log2"
  )
  expect_setequal(scale$aesthetics, c("colour", "fill"))
  ratios <- scale$transform(c(0.5, 1, 2))
  scale$train(ratios[3])
  expect_equal(scale$get_limits(), c(0, 1))
  scale$train(ratios)
  expect_equal(scale$map(ratios), geyser)
})

test_that("the midpoint must be a single finite number", {
  for (x in list(NA_real_, Inf, -Inf, c(0, 1))) {
    expect_error(scale_grafit_diverging(midpoint = x), "midpoint")
  }
})
