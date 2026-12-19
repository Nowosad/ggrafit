.onLoad <- function(libname, pkgname) {
  fonts <- system.file(
    "fonts", package = pkgname, lib.loc = libname, mustWork = TRUE
  )
  files <- list.files(fonts, pattern = "[.]ttf$", full.names = TRUE)
  systemfonts::add_fonts(files)
}
