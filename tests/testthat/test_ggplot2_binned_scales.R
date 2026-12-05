test_that("binned scales are exported for colour and fill", {
  skip_if_not_installed("ggplot2", "3.3.0")

  expect_s3_class(scale_colour_scico_b(), "ScaleBinned")
  expect_s3_class(scale_fill_scico_b(), "ScaleBinned")
  expect_identical(scale_colour_scico_b()$aesthetics, "colour")
  expect_identical(scale_fill_scico_b()$aesthetics, "fill")
  expect_identical(scale_color_scico_b, scale_colour_scico_b)
})

test_that("binned scales use explicit breaks and palette options", {
  skip_if_not_installed("ggplot2", "3.3.0")

  data <- data.frame(x = 1:6, value = c(1, 2, 3, 7, 8, 10))
  plot <- ggplot2::ggplot(data, ggplot2::aes(x, 1, fill = value, colour = value)) +
    ggplot2::geom_point(shape = 21)
  breaks <- c(4, 9)
  palette <- scico(256, alpha = 0.5, direction = -1, palette = "oslo")
  expected <- ggplot2::ggplot_build(
    plot + ggplot2::scale_fill_stepsn(colours = palette, breaks = breaks)
  )$data[[1]]$fill
  observed <- ggplot2::ggplot_build(
    plot +
      scale_fill_scico_b(breaks = breaks, alpha = 0.5, direction = -1, palette = "oslo") +
      scale_colour_scico_b(breaks = breaks, alpha = 0.5, direction = -1, palette = "oslo")
  )$data[[1]]

  expect_length(unique(observed$fill), 3)
  expect_identical(observed$fill[1:3], rep(observed$fill[1], 3))
  expect_identical(observed$fill[4], observed$fill[5])
  expect_identical(observed$fill, expected)
  expect_identical(observed$colour, expected)
})
