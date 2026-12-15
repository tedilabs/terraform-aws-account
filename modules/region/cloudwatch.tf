###################################################
# CloudWatch OAM (Observability Access Manager)
###################################################

locals {
  oam_sink_policy = var.cloudwatch.oam_sink != null ? {
    telemetry_types                   = var.cloudwatch.oam_sink.telemetry_types
    allowed_source_accounts           = var.cloudwatch.oam_sink.allowed_source_accounts
    allowed_source_organizations      = var.cloudwatch.oam_sink.allowed_source_organizations
    allowed_source_organization_paths = var.cloudwatch.oam_sink.allowed_source_organization_paths
  } : null
}

# TODO: Move to other module
module "cloudwatch_oam_sink" {
  count = var.cloudwatch.oam_sink != null ? 1 : 0

  source = "git::https://github.com/tedilabs/terraform-aws-cloudwatch.git//modules/oam-sink?ref=v0.4.0"

  region = var.region
  name   = var.cloudwatch.oam_sink.name

  managed_policy = length(concat(
    local.oam_sink_policy.allowed_source_accounts,
    local.oam_sink_policy.allowed_source_organizations,
    local.oam_sink_policy.allowed_source_organization_paths,
  )) > 0 ? local.oam_sink_policy : null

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
