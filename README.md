
<!-- Edit README.Rmd to update README.md. -->

# ggrafit

**ggrafit** provides a minimal ggplot2 theme for scientific figures and maps.
It pairs the bundled Krub fonts with [rcartocolor](https://jakubnowosad.com/rcartocolor/) palettes for color and fill.

## Installation

``` r
# install.packages("pak")
pak::pak("Nowosad/ggrafit")
```

## Plot categories

Add `theme_grafit()` to a plot or use `theme_set(theme_grafit())` for the whole session.

``` r
# install.packages("spData")
library(ggplot2)
library(ggrafit)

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

With more than 12 categories, **ggrafit** warns and switches from Safe to Dynamic.

## Map continuous values

The theme uses Emrld for continuous values such as life expectancy.

``` r
# install.packages("sf")
life_map <- ggplot(spData::world, aes(fill = lifeExp)) +
  geom_sf(color = "white", linewidth = 0.15) +
  coord_sf(crs = 8857, datum = NA) +
  labs(title = "Life expectancy at birth in 2014", fill = "Years",
       caption = "Gray indicates missing data") +
  theme_grafit()

life_map
```

<img src="man/figures/README-life-expectancy-1.png" alt="Life expectancy at birth in 2014 ranges from about 51 years in pale yellow-green to 84 years in dark blue-green." width="100%" />

The Geyser palette shows values below 70 years in teal and values above 70 in orange.

``` r
life_map + scale_grafit_diverging(midpoint = 70)
```

<img src="man/figures/README-reference-1.png" alt="Life expectancy was below 70 years in much of sub-Saharan Africa and above 70 in most of Europe and the Americas." width="100%" />

The scale defaults to `fill` and a midpoint of zero.
For points or lines, use `scale_grafit_diverging("color")`.

## Save a figure

Use ragg for PNGs with the bundled Krub fonts.

``` r
# install.packages("ragg")
ggsave("coffee.png", production, device = ragg::agg_png, width = 7, height = 4)
```

For **PDF**, use `device = grDevices::cairo_pdf` with Krub installed on your system.
With R’s default PDF device, use `theme_grafit(base_family = "sans")`.

In **Quarto with Typst**, use `dev: ragg_png` for bitmaps or `dev: svglite` for vector figures.
For SVGs, set [`TYPST_FONT_PATHS`](https://quarto.org/docs/output-formats/typst.html#fonts-support) in the R session that launches Quarto so Typst can find Krub.
Omit `font-paths` from the YAML because it overrides this setting.

``` r
Sys.setenv(TYPST_FONT_PATHS = system.file("fonts", package = "ggrafit"))
quarto::quarto_render("report.qmd", output_format = "typst")
```

## Licenses

The R code uses the [MIT license](LICENSE.md) and the Krub fonts use the [SIL Open Font License 1.1](inst/fonts/OFL.txt).
