#' Get the HTML of the NAISS courses page
#' @return the HTML as text
#' @export
get_naiss_html <- function() {
  response <- httr::RETRY(
    "GET", scoreto::get_provider_courses_url("NAISS"),
    httr::config(ssl_verifypeer = 0L),
    times = 3, pause_base = 2, quiet = TRUE
  )
  httr::stop_for_status(response)
  httr::content(response, as = "text", encoding = "UTF-8")
}
