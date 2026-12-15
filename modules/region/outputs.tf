output "region" {
  description = "The AWS region this module resources resides in."
  value       = var.region
}

output "id" {
  description = "The ID of the current region."
  value       = data.aws_region.this.region
}

output "code" {
  description = "The short code of the current region."
  value       = local.region_codes[local.region]
}

output "name" {
  description = "The name of the current region."
  value       = data.aws_region.this.region
}

output "description" {
  description = "The description of the current region in this format: `Location (Region name)`"
  value       = data.aws_region.this.description
}

output "cloudwdatch" {
  description = <<EOF
  The region-level configurations of CloudWatch service.
    `oam_sink` - A configuration of CloudWatch OAM(Observability Access Manager) sink.
  EOF
  value = {
    oam_sink = one([
      for sink in module.cloudwatch_oam_sink : merge(sink, local.oam_sink_policy)
    ])
  }
}

output "ebs" {
  description = <<EOF
  The region-level configurations of EBS service.
    `default_encryption` - The configurations for EBS Default Encryption.
  EOF
  value = {
    default_encryption = {
      enabled = aws_ebs_encryption_by_default.this.enabled
      kms_key = one(aws_ebs_default_kms_key.this[*].key_arn)
    }
    snapshot_public_access_mode = aws_ebs_snapshot_block_public_access.this.state
  }
}

output "ec2" {
  description = <<EOF
  The region-level configurations of EC2 service.
    `allowed_amis` - The configuration of Allowed AMIs for the current AWS region.
    `ami_public_access_mode` - The mode of block public access for AMIs at the account level in the current AWS region.
    `default_credit_specifications` - A map of the default credit options for CPU usage of burstable performance instances in the current AWS region. The key is the instance family, the value is the credit option.
    `instance_metadata_defaults` - The configuration of the regional instance metadata default settings.
    `serial_console_enabled` - Whether serial console access is enabled for the current AWS region.
  EOF
  value = {
    allowed_amis = {
      mode = {
        for k, v in local.ec2_allowed_amis_mode :
        v => k
      }[coalesce(one(aws_ec2_allowed_images_settings.this[*].state), "disabled")]
      criteria = var.ec2.allowed_amis.criteria
    }
    ami_public_access_mode = aws_ec2_image_block_public_access.this.state
    default_credit_specifications = {
      for family, specification in aws_ec2_default_credit_specification.this :
      family => specification.cpu_credits
    }
    instance_metadata_defaults = var.ec2.instance_metadata_defaults
    serial_console_enabled     = aws_ec2_serial_console_access.this.enabled
  }
}

output "ecs" {
  description = <<EOF
  The region-level configurations of ECS service.
    `container_insights` - The default Container Insights settings for new ECS clusters.
    `awsvpc_trunking_enabled` - Whether ENI trunking is enabled for `awsvpc` network mode.
    `dual_stack_ipv6_enabled` - Whether dual-stack IPv6 networking is enabled for Fargate tasks.
    `default_log_driver_mode` - The default log driver mode for ECS containers.
    `fargate` - The ECS Fargate settings.
  EOF
  value = {
    container_insights = {
      mode = {
        for k, v in local.ecs_container_insights_mode :
        v => k
      }[aws_ecs_account_setting_default.container_insights_mode.value]
    }
    awsvpc_trunking_enabled = aws_ecs_account_setting_default.awsvpc_trunking.value == "enabled"
    dual_stack_ipv6_enabled = aws_ecs_account_setting_default.dual_stack_ipv6.value == "enabled"
    default_log_driver_mode = aws_ecs_account_setting_default.default_log_driver_mode.value
    fargate = {
      event_windows = aws_ecs_account_setting_default.fargate_event_windows.value == "enabled"
      # fips_mode                   = aws_ecs_account_setting_default.fargate_fips_mode.value == "enabled"
      task_retirement_wait_period = tonumber(aws_ecs_account_setting_default.fargate_task_retirement_wait_period.value)
    }
  }
}

output "rds" {
  description = <<EOF
  The region-level configurations of RDS service.
    `default_certificate_identifier` - The default certificate identifier for RDS instances in the current AWS region.
  EOF
  value = {
    default_certificate_identifier = one(aws_rds_certificate.this[*].certificate_identifier)
  }
}

output "resource_explorer" {
  description = <<EOF
  The region-level configurations of Resource Explorer service.
    `enabled` - Whether the Resource Explorer is enabled in the current AWS region.
    `index_type` - The type of the index.
    `views` - The list of views.
  EOF
  value = {
    enabled    = length(aws_resourceexplorer2_index.this) > 0
    index_arn  = one(aws_resourceexplorer2_index.this[*].arn)
    index_type = one(aws_resourceexplorer2_index.this[*].type)
    views = {
      for name, view in aws_resourceexplorer2_view.this :
      name => {
        arn                            = view.arn
        name                           = view.name
        is_default                     = view.default_view
        scope                          = view.scope
        filter_queries                 = view.filters[*].filter_string
        additional_resource_attributes = view.included_property[*].name
      }
    }
  }
}

output "service_quotas" {
  description = <<EOF
  The region-level configurations of Service Quotas.
  EOF
  value = {
    requests = {
      for code, quota in aws_servicequotas_service_quota.this :
      code => {
        quota_code    = quota.quota_code
        quota_name    = quota.quota_name
        default_value = quota.default_value
        value         = quota.value
      }
    }
    auto_management = {
      enabled          = length(aws_servicequotas_auto_management.this) > 0
      level            = one(aws_servicequotas_auto_management.this[*].opt_in_level)
      type             = one(aws_servicequotas_auto_management.this[*].opt_in_type)
      exclusion_list   = one(aws_servicequotas_auto_management.this[*].exclusion_list)
      notification_arn = one(aws_servicequotas_auto_management.this[*].notification_arn)
    }
  }
}

output "ses" {
  description = <<EOF
  The region-level configurations of SES service.
    `suppression_reasons` - A set of the reasons that email addresses will be automatically added to the suppression list for your account.
  EOF
  value = {
    suppression_reasons = aws_sesv2_account_suppression_attributes.this.suppressed_reasons
  }
}

output "vpc" {
  description = <<EOF
  The region-level configurations of VPC.
  EOF
  value = {
    availability_zone_groups = {
      for name, group in aws_ec2_availability_zone_group.this :
      name => group.opt_in_status == "opted-in"
    }
    block_public_access_mode = (one(aws_vpc_block_public_access_options.this) != null
      ? {
        for k, v in local.block_public_access_mode :
        v => k
      }[aws_vpc_block_public_access_options.this[0].internet_gateway_block_mode]
      : "OFF"
    )
  }
}

output "resource_group" {
  description = "The resource group created to manage resources in this module."
  value = merge(
    {
      enabled = var.resource_group.enabled && var.module_tags_enabled
    },
    (var.resource_group.enabled && var.module_tags_enabled
      ? {
        arn  = module.resource_group[0].arn
        name = module.resource_group[0].name
      }
      : {}
    )
  )
}
