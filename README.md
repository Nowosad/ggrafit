
<!-- Edit README.Rmd to update README.md. -->

# grafit

**grafit** gives ggplot2, tmap and grid figures a consistent style with the bundled Krub fonts.
Use `base_size` and `base_family` to adjust the typography in all three.

## Installation

``` r
# install.packages("pak")
pak::pak("Nowosad/grafit")
# For the examples
# install.packages(c("spData", "sf", "tmap", "ragg"))
```

## ggplot2

`theme_grafit()` uses Safe for up to 12 categories and Dynamic for larger sets.
Continuous values use Emrld.

``` r
library(grafit)
library(ggplot2)

coffee <- subset(spData::coffee_data, coffee_production_2017 >= 300)

production <- ggplot(coffee, aes(
  x = coffee_production_2017,
  y = reorder(name_long, coffee_production_2017),
  fill = name_long
)) +
  geom_col(width = 0.75, show.legend = FALSE) +
  labs(title = "Coffee production in 2017",
       x = "Thousands of 60 kg bags", y = NULL) +
  theme_grafit()

production
```

<img src="man/figures/README-coffee-1.png" alt="Brazil has the highest coffee production estimate, followed by Vietnam, Colombia, Peru, India, Uganda, and Indonesia." width="100%" />

Use `scale_grafit_diverging()` to highlight differences from a reference value.
Here, teal indicates fewer than 70 years and orange indicates more.

``` r
ggplot(spData::world, aes(fill = lifeExp)) +
  geom_sf(color = "white", linewidth = 0.15) +
  coord_sf(crs = 8857, datum = NA) +
  labs(title = "Life expectancy at birth in 2014", fill = "Years",
       caption = "Gray indicates missing data") +
  theme_grafit() +
  scale_grafit_diverging(midpoint = 70)
```

<img src="man/figures/README-reference-1.png" alt="Life expectancy was below 70 years in much of sub-Saharan Africa and above 70 in most of Europe and the Americas." width="100%" />

## tmap

`tm_grafit()` styles a single static map in tmap 4 or later.
Choose the palette in the map layer.

``` r
library(tmap)

tm_shape(spData::world, crs = 8857) +
  tm_polygons("lifeExp", col = "white", lwd = 0.4,
              fill.scale = tm_scale_continuous(values = "carto.emrld"),
              fill.legend = tm_legend(title = "Years")) +
  tm_title("Life expectancy at birth in 2014") +
  tm_grafit()
```

<img src="man/figures/README-life-expectancy-1.png" alt="Life expectancy at birth in 2014 ranges from about 51 years in pale yellow-green to 84 years in dark blue-green." width="100%" />

## grid

Pass `gpar_grafit()` to `gp` and override individual settings as needed.

``` r
library(grid)

grid.newpage()
grid.text(c("Sample", "Fit model", "Predict"), x = c(0.15, 0.5, 0.85),
          gp = gpar_grafit("strip"))
grid.segments(c(0.25, 0.61), 0.5, c(0.39, 0.75), 0.5,
              arrow = arrow(length = unit(2, "mm")), gp = gpar_grafit("line", lwd = 1))
```

<img src="man/figures/README-workflow-1.png" alt="Three steps linked by arrows from sampling to model fitting to prediction." width="100%" />

## Save a figure

Use ragg for PNGs with the bundled Krub fonts.

``` r
ggsave("coffee.png", production, device = ragg::agg_png, width = 7, height = 4)
```

For PDF, use `grDevices::cairo_pdf` with Krub installed on your system or `base_family = "sans"` with the default PDF device.

For Quarto with Typst, use `dev: ragg_png` or `dev: svglite`.
For SVGs, set [`TYPST_FONT_PATHS`](https://quarto.org/docs/output-formats/typst.html#fonts-support) before rendering and omit `font-paths` from the YAML.

``` r
Sys.setenv(TYPST_FONT_PATHS = system.file("fonts", package = "grafit"))
quarto::quarto_render("report.qmd", output_format = "typst")
```

## Licenses

The R code uses the [MIT license](LICENSE.md) and the Krub fonts use the [SIL Open Font License 1.1](inst/fonts/OFL.txt).
