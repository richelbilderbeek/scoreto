#' Get the Code Refinery courses
#'
#' The Code Refinery courses are listed in the 'CodeRefinery' section
#' of the NAISS upcoming courses page.
#' Rows without a concrete date (e.g. 'Spring 2027') are skipped.
#' @param html_text HTML text to parse, as can be obtained by
#' \link{get_code_refinery_html} or \link{get_test_code_refinery_html}
#' @return a table with all Code Refinery courses.
#' @export
get_code_refinery_courses <- function(
  html_text = scoreto::get_code_refinery_html()
) {
  website <- rvest::read_html(paste(html_text, collapse = "\n"))
  table <- website |>
    rvest::html_element(
      xpath = "//h2[@id='coderefinery']/following-sibling::table[1]"
    )
  testthat::expect_false(inherits(table, "xml_missing"))

  t <- table |> rvest::html_table()
  testthat::expect_true(
    all(names(t) == c("Date", "Workshop", "Location", "Info"))
  )

  row_texts <- as.character(
    table |> rvest::html_element("tbody") |> rvest::html_elements("tr")
  )
  course_urls <- stringr::str_match(row_texts, "a href=\"([^\"]+)")[, 2]
  testthat::expect_equal(nrow(t), length(course_urls))

  # Only keep the rows with a concrete date, i.e. with a month name
  month_names <- paste(month.name, collapse = "|")
  has_date <- stringr::str_detect(t$Date, month_names)
  t <- t[has_date, ]
  course_urls <- course_urls[has_date]

  if (nrow(t) == 0) {
    empty_tibble <- scoreto::create_test_courses_table()[c(), ]
    return(empty_tibble)
  }

  english_date_ranges <- t$Date
  from_dates <- scoreto::convert_english_dates_to_iso_8601(
    scoreto::extract_english_from_dates(english_date_ranges)
  )
  to_dates <- scoreto::convert_english_dates_to_iso_8601(
    scoreto::extract_english_to_dates(english_date_ranges)
  )
  testthat::expect_true(all(scoreto::are_correctly_formatted_dates(from_dates)))
  testthat::expect_true(all(scoreto::are_correctly_formatted_dates(to_dates)))

  # Courses without a link get the URL of the courses page
  na_indices <- which(is.na(course_urls))
  course_urls[na_indices] <- scoreto::get_code_refinery_courses_url()

  # Remove trailing slashes
  course_urls <- stringr::str_replace(course_urls, "/$", "")

  tibble::tibble(
    date_from = from_dates,
    date_to = to_dates,
    course_name = t$Workshop,
    course_url = course_urls,
    provider_courses_url = scoreto::get_code_refinery_courses_url(),
    provider_name = "Code Refinery"
  )
}
