#' @title Use the xkcd API
#' @description
#' Given a comic number, the `xkcd()` function calls the xkcd JSON API and returns a list object holding metadata about the comic.
#' @param number Scalar numeric vector identifying an xkcd comic number
#' @importFrom jsonlite read_json
#' @returns A list of 13 elements
#' * month: A scalar character vector
#' * num: A scalar numeric vector
#' * link: A scalar character vector, may be empty
#' * year: A scalar character vector
#' * news: A scalar character vector, may be empty
#' * safe_title: A scalar character vector
#' * transcript: A scalar character vector
#' * alt: A scalar character vector
#' * img: A scalar character vector
#' * title: A scalar character vector
#' * day: A scalar character vector
#' @examples
#' dino_time <- xkcd(15)
#' str(dino_time)
#' @export
#'
#'
#'