mock_provider "aws" {
  mock_data "aws_caller_identity" {
    defaults = { account_id = "111122223333" }
  }
}

mock_provider "awscc" {}

variables {
  name      = "test-account"
  telemetry = { enabled = false }
}

run "disabled_by_default" {
  command = plan

  assert {
    condition     = length(aws_spot_datafeed_subscription.this) == 0
    error_message = "The subscription must be disabled by default."
  }
}

run "missing_bucket" {
  command = plan

  variables {
    ec2_spot_datafeed_subscription = { enabled = true }
  }

  expect_failures = [var.ec2_spot_datafeed_subscription]
}

run "null_bucket_name" {
  command = plan

  variables {
    ec2_spot_datafeed_subscription = {
      enabled   = true
      s3_bucket = { name = null }
    }
  }

  expect_failures = [var.ec2_spot_datafeed_subscription]
}

run "blank_bucket_name" {
  command = plan

  variables {
    ec2_spot_datafeed_subscription = {
      enabled   = true
      s3_bucket = { name = "   " }
    }
  }

  expect_failures = [var.ec2_spot_datafeed_subscription]
}

run "valid_bucket" {
  command = plan

  variables {
    ec2_spot_datafeed_subscription = {
      enabled   = true
      s3_bucket = { name = "spot-data-feed" }
    }
  }

  assert {
    condition     = aws_spot_datafeed_subscription.this[0].bucket == "spot-data-feed"
    error_message = "The subscription must use the configured bucket."
  }
}
