test_that("minimal use", {
  t <- create_test_courses_table()
  expect_silent(check_courses_table(t))
})

test_that("empty table is valid", {
  t <- create_test_courses_table()[c(), ]
  expect_silent(check_courses_table(t))
})

test_that("abuse", {
  expect_error(
    check_courses_table("nonsense"),
    "'t' is not a tibble, but a 'character'"
  )
  expect_error(
    check_courses_table(create_test_courses_table()[, -1]),
    "'t' has the invalid amount of names"
  )
  t <- create_test_courses_table()
  names(t)[1] <- "nonsense"
  expect_error(check_courses_table(t), "'t' has incorrect column names")

  t <- create_test_courses_table()
  t$course_url <- NA
  expect_error(check_courses_table(t), "'t' has an NA as a course URL")

  t <- create_test_courses_table()
  t$date_from <- NA
  expect_error(check_courses_table(t), "'t' has an NA as a from date")

  t <- create_test_courses_table()
  t$date_to <- NA
  expect_error(check_courses_table(t), "'t' has an NA as a to date")

  t <- create_test_courses_table()
  t$course_url <- "nonsense"
  expect_error(check_courses_table(t), "'t' has malformed course URLs")

  t <- create_test_courses_table()
  t$provider_courses_url <- "nonsense"
  expect_error(check_courses_table(t), "'t' has malformed provider URLs")

  t <- create_test_courses_table()
  t$date_from <- "nonsense"
  expect_error(check_courses_table(t), "'t' has malformed from dates")

  t <- create_test_courses_table()
  t$date_to <- "nonsense"
  expect_error(check_courses_table(t), "'t' has malformed to dates")
})

test_that("malformed dates are reported by their row index", {
  t <- rbind(create_test_courses_table(), create_test_courses_table())
  t$date_from[2] <- "nonsense"
  expect_error(check_courses_table(t), "Row indices: 2\n")
  t <- rbind(create_test_courses_table(), create_test_courses_table())
  t$date_to[2] <- "nonsense"
  expect_error(check_courses_table(t), "Row indices: 2\n")
})
