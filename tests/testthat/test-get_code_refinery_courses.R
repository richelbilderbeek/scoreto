test_that("use on today's data", {
  t <- get_code_refinery_courses()
  expect_true(is_correctly_formatted_courses_table(t))
})

test_that("use on testing data", {
  t <- get_code_refinery_courses(html_text = get_test_code_refinery_html())
  expect_true(is_correctly_formatted_courses_table(t))
})

test_that("use on NAISS testing data, 2026-06-23", {
  t <- get_code_refinery_courses(
    html_text = readr::read_lines(get_scoreto_path("naiss_20260623.html"))
  )
  check_courses_table(t)
  expect_true(is_correctly_formatted_courses_table(t))
  expect_equal(2, nrow(t))
  expect_equal(c("2026-09-22", "2026-09-29"), t$date_from)
  expect_equal(c("2026-09-24", "2026-10-01"), t$date_to)
  expect_equal(rep("CodeRefinery tools workshop", 2), t$course_name)
  expect_equal(
    rep("https://coderefinery.org/workshops/upcoming", 2),
    t$course_url
  )
  expect_equal(rep("Code Refinery", 2), t$provider_name)
})

test_that("rows without a concrete date are skipped", {
  html_text <- paste0(
    "<h2 id=\"coderefinery\">CodeRefinery</h2>",
    "<table><thead><tr>",
    "<th>Date</th><th>Workshop</th><th>Location</th><th>Info</th>",
    "</tr></thead><tbody><tr>",
    "<td>Spring 2027</td>",
    "<td><a href=\"https://coderefinery.org/\">CodeRefinery tools workshop</a>",
    "</td><td>Online</td><td>Intro to git</td>",
    "</tr></tbody></table>"
  )
  t <- get_code_refinery_courses(html_text = html_text)
  expect_equal(0, nrow(t))
})

# nolint start
# Obsolete: the Code Refinery courses are no longer collected from
# the CodeRefinery website, but from the NAISS upcoming courses page
#
# test_that("use on testing data, 2026-01-30", {
#   t <- get_code_refinery_courses(html_text = readr::read_lines(get_scoreto_path("code_refinery_20260130.html"))) # nolint
#   check_courses_table(t)
#   expect_true(is_correctly_formatted_courses_table(t))
# })
#
# test_that("use on testing data, 2026-02-28", {
#   t <- get_code_refinery_courses(html_text = readr::read_lines(get_scoreto_path("code_refinery_20260228.html"))) # nolint
#   expect_true(is_correctly_formatted_courses_table(t))
# })
# nolint end
