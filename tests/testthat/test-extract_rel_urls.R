test_that("use", {
  expect_equal(
    extract_rel_urls(
      text = paste0(
        "<p><a class=\"md-button md-button--primary\" ",
        "href=\"../uppmax_intro_course/\">",
        "Introduction to Linux and UPPMAX <br> ",
        "<em>August 24-26 2026</em></a></p>"
      )
    ),
    "../uppmax_intro_course"
  )
})

test_that("use", {
  text <- c(
    paste0(
      "<p><a class=\"md-button md-button--primary\" ",
      "href=\"../uppmax_intro_course/\">",
      "Introduction to Linux and UPPMAX <br> ",
      "<em>August 24-26 2026</em></a></p>"
    ),
    paste0(
      "<p><a class=\"md-button md-button--primary\" ",
      "href=\"https://uppmax.github.io/bianca_workshops/beginner/intro/\">",
      "Introduction to Bianca: Handling Sensitive Research Data <br> ",
      "<em>September 18 2026</em></a></p>"
    )
  )
  rel_urs <- extract_rel_urls(text = text)
  expect_true(is.na(rel_urs[2]))
})
