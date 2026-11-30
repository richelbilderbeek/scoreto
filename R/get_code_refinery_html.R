#' Get the Code Refinery courses website as HTML
#' @seealso use \link{get_test_code_refinery_html}
#' to get similar HTML text to be
#' used in testing
#' @return HTML text
#' @export
get_code_refinery_html <- function() {
  scoreto::download_html(scoreto::get_code_refinery_courses_url())
}
