test_that("use", {
  expect_error(download_html("https://nonsense.url"))
})
