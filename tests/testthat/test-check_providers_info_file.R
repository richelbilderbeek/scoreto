test_that("use", {
  expect_no_warning(check_providers_info_file())
  expect_no_error(check_providers_info_file())
  expect_error(
    check_providers_info_file(
      info_path = scoreto::get_scoreto_path("providers_info_bad_1.csv")
    )
  )
})
