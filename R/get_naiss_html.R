#' Get the HTML of the NAISS courses page.
#'
#' Only the NAISS courses pages has a specialized
#' HTML download function, as it seems more finicky
#' (i.e. prone to fail on the first try)
#' than the other course provider websites
#' @return the HTML as text
#' @export
get_naiss_html <- function() {
  scoreto::download_html(scoreto::get_provider_courses_url("NAISS"))
}
