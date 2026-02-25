test_that("kernel_from_dist works", {
  dist <- matrix(c(0,1,1,0), 2, 2, dimnames = list(c("a","b"),c("a","b")))
  K1 <- kernel_from_dist(dist, alpha = 1, kernel = "gaussian")
  K2 <- kernel_from_dist(dist, alpha = 1, kernel = "laplacian")
  expect_equal(dim(K1), c(2,2))
  expect_equal(dim(K2), c(2,2))
  expect_true(all(diag(K1) == 1))
  expect_true(all(diag(K2) == 1))
})
