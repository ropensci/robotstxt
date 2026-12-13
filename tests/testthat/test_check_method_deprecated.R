test_that("explicit use of the `check_method` parameter is deprecated", {

  rtxt <- rt_get_rtxt("allow_single_bot.txt")

  old_options <- options(lifecycle_verbosity = "warning")
  on.exit(options(old_options), add = TRUE)

  # deprecation warning when the parameter is given explicitly ...
  expect_warning(
    paths_allowed(
      robotstxt_list = list(rtxt),
      domain         = "test.de",
      paths          = "/temp/",
      check_method   = "spiderbar"
    ),
    regexp = "deprecated"
  )

  # ... also for the former 'robotstxt' method ...
  expect_warning(
    paths_allowed(
      robotstxt_list = list(rtxt),
      domain         = "test.de",
      paths          = "/temp/",
      check_method   = "robotstxt"
    ),
    regexp = "deprecated"
  )

  # ... and no warning when the parameter is not used at all
  expect_warning(
    paths_allowed(
      robotstxt_list = list(rtxt),
      domain         = "test.de",
      paths          = "/temp/"
    ),
    regexp = NA
  )
})
