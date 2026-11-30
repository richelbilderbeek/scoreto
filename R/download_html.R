#' Download a web page as lines of HTML text
#'
#' Downloads a web page, retrying a few times to be robust against
#' temporary connection problems.
#' @param url the URL of the web page
#' @return the HTML text, as a character vector with one element per line
#' @export
download_html <- function(url) {
  response <- httr::RETRY(
    "GET", url,
    httr::config(ssl_verifypeer = 0L),
    httr::timeout(30),
    times = 3, pause_base = 2, quiet = TRUE
  )
  httr::stop_for_status(response)
  text <- httr::content(response, as = "text", encoding = "UTF-8")
  strsplit(text, "\r?\n")[[1]]
}
