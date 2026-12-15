mock_provider "aws" {
  override_during = plan

  mock_resource "aws_oam_sink" {
    defaults = {
      arn = "arn:aws:oam:ap-northeast-2:111122223333:sink/11111111-1111-1111-1111-111111111111"
    }
  }

  mock_resource "aws_oam_sink_policy" {
    defaults = {
      arn = "arn:aws:oam:ap-northeast-2:111122223333:sink/22222222-2222-2222-2222-222222222222"
    }
  }
}

variables {
  region    = "ap-northeast-2"
  telemetry = { enabled = false }
}

run "no_sink" {
  command = plan

  assert {
    condition     = output.cloudwdatch.oam_sink == null
    error_message = "The region must omit the sink by default."
  }
}

run "standalone_sink" {
  command = plan

  variables {
    cloudwatch = {
      oam_sink = { name = "monitoring" }
    }
  }

  assert {
    condition = (
      output.cloudwdatch.oam_sink.region == var.region &&
      output.cloudwdatch.oam_sink.arn == "arn:aws:oam:ap-northeast-2:111122223333:sink/11111111-1111-1111-1111-111111111111"
    )
    error_message = "A sink without allowed sources must use the selected region and have no policy."
  }
}

run "organization_sink" {
  command = plan

  variables {
    cloudwatch = {
      oam_sink = {
        name                         = "monitoring"
        telemetry_types              = ["AWS::CloudWatch::Metric"]
        allowed_source_organizations = ["o-1234567890"]
      }
    }
  }

  assert {
    condition = (
      output.cloudwdatch.oam_sink.arn == "arn:aws:oam:ap-northeast-2:111122223333:sink/22222222-2222-2222-2222-222222222222" &&
      output.cloudwdatch.oam_sink.telemetry_types == var.cloudwatch.oam_sink.telemetry_types &&
      output.cloudwdatch.oam_sink.allowed_source_organizations == var.cloudwatch.oam_sink.allowed_source_organizations &&
      length(output.cloudwdatch.oam_sink.allowed_source_accounts) == 0 &&
      length(output.cloudwdatch.oam_sink.allowed_source_organization_paths) == 0
    )
    error_message = "An allowed organization must enable the policy and preserve the regional sink output."
  }
}
