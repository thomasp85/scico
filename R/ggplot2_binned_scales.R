#' Binned scico scales for ggplot2
#'
#' Use a scico palette to colour intervals of a continuous variable. These
#' scales require ggplot2 3.3.0 or later.
#'
#' @inheritParams scale_colour_scico
#' @param ... Arguments passed to [ggplot2::scale_colour_stepsn()]. Supply
#'   `breaks` to set bin boundaries explicitly, for example at quantiles.
#'   For transformations, use `transform` on ggplot2 3.5.0 and later or
#'   `trans` on earlier versions.
#' @return A `ScaleBinned` object that can be added to a `ggplot` object.
#' @seealso [ggplot2-scales] for continuous and discrete scales.
#'
#' @examples
#' if (require("ggplot2") && utils::packageVersion("ggplot2") >= "3.3.0") {
#'   ggplot(faithfuld, aes(waiting, eruptions, fill = density)) +
#'     geom_raster() +
#'     scale_fill_scico_b(breaks = c(0.01, 0.02, 0.03))
#' }
#'
#' @name ggplot2-binned-scales
#' @rdname ggplot2-binned-scales
#' @importFrom scales rescale
#' @export
scale_colour_scico_b <- function(..., alpha = NULL, begin = 0, end = 1,
                                 direction = 1, palette = "bilbao", midpoint = NA,
                                 aesthetics = "colour") {
  if (!requireNamespace("ggplot2", quietly = TRUE) ||
      utils::packageVersion("ggplot2") < "3.3.0") {
    stop("ggplot2 3.3.0 or later is required for binned scales", call. = FALSE)
  }
  rescaler <- if (is.na(midpoint)) rescale else mid_rescaler(midpoint)
  ggplot2::scale_colour_stepsn(
    colours = scico(256, alpha, begin, end, direction, palette),
    ...,
    rescaler = rescaler,
    aesthetics = aesthetics
  )
}

#' @rdname ggplot2-binned-scales
#' @export
scale_color_scico_b <- scale_colour_scico_b

#' @rdname ggplot2-binned-scales
#' @export
scale_fill_scico_b <- function(..., alpha = NULL, begin = 0, end = 1,
                               direction = 1, palette = "bilbao", midpoint = NA,
                               aesthetics = "fill") {
  scale_colour_scico_b(
    ..., alpha = alpha, begin = begin, end = end, direction = direction,
    palette = palette, midpoint = midpoint, aesthetics = aesthetics
  )
}
