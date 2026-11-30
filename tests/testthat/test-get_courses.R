test_that("use on current online websites", {
  if (beautier::is_on_ci()) {
    t <- get_courses()
    expect_true(is_correctly_formatted_courses_table(t))

    # All dates must be relevant
    expect_true(all(t$date_to >= lubridate::today()))

    # All course URLs must exist
    invalid_urls <- t$course_url[!are_valid_links(t$course_url)]
    expect_equal(
      0, length(invalid_urls),
      info = paste(invalid_urls, collapse = "\n")
    )
  }
})
