###################################################
# CloudWatch OAM (Observability Access Manager)
###################################################

# TODO: Move to other module
module "cloudwatch_oam_sink" {
  source  = "tedilabs/cloudwatch/aws//modules/oam-sink"
  version = "~> 0.4.0"

  count = var.cloudwatch.oam_sink != null ? 1 : 0

  region = var.region

  name = var.cloudwatch.oam_sink.name

  policy         = var.cloudwatch.oam_sink.policy
  managed_policy = var.cloudwatch.oam_sink.managed_policy

  resource_group = {
    enabled = false
  }
  module_tags_enabled = false

  tags = merge(
    local.module_tags,
    var.tags,
    var.cloudwatch.oam_sink.tags,
  )

  telemetry = {
    enabled = false
  }
}
