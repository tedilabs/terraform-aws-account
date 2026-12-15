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
    error_message = "A standalone sink must use the selected region and have no policy."
  }
}

run "managed_policy" {
  command = plan

  variables {
    cloudwatch = {
      oam_sink = {
        name = "monitoring"
        managed_policy = {
          telemetry_types              = ["AWS::CloudWatch::Metric"]
          allowed_source_organizations = ["o-1234567890"]
        }
      }
    }
  }

  assert {
    condition     = output.cloudwdatch.oam_sink.arn == "arn:aws:oam:ap-northeast-2:111122223333:sink/22222222-2222-2222-2222-222222222222"
    error_message = "The sink must use the generated policy."
  }

  assert {
    condition     = output.cloudwdatch.oam_sink == module.cloudwatch_oam_sink[0]
    error_message = "The region must return the OAM sink module outputs unchanged."
  }
}

run "custom_policy" {
  command = plan

  variables {
    cloudwatch = {
      oam_sink = {
        name = "monitoring"
        policy = jsonencode({
          Version = "2012-10-17"
          Statement = [{
            Effect    = "Deny"
            Principal = "*"
            Action    = ["oam:CreateLink", "oam:UpdateLink"]
            Resource  = "*"
          }]
        })
      }
    }
  }

  assert {
    condition     = output.cloudwdatch.oam_sink.arn == "arn:aws:oam:ap-northeast-2:111122223333:sink/22222222-2222-2222-2222-222222222222"
    error_message = "The sink must use the custom policy."
  }
}
