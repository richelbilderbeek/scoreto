#' Get the HTML of the NAISS courses page
#' @return the HTML as text
#' @export
get_naiss_html <- function() {
  scoreto::download_html(scoreto::get_provider_courses_url("NAISS"))
}
