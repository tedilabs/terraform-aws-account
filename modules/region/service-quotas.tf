locals {
  # PRs to add more of these mappings are very welcome. For more information
  # on how to find the Service Code and Quota Code, see the README.md!
  quota_codes = {
    # EC2
    "ec2/eips-per-region"                    = "L-0263D0A3"
    "ec2/ondemand-standard-vcpus-per-region" = "L-1216C47A"
    "ec2/spot-standard-vcpus-per-region"     = "L-34B43A08"
    # FMS
    "fms/accounts-per-organization-filter"                         = "L-0C779DC8"
    "fms/applications-per-application-list"                        = "L-A423D1D9"
    "fms/rule-groups-per-dns-firewall-policy"                      = "L-5A240155"
    "fms/policies-per-region"                                      = "L-0B28E140"
    "fms/primary-security-groups-per-common-security-group-policy" = "L-2898441F"
    "fms/protocols-per-protocol-list"                              = "L-1513E67B"
    "fms/tags-per-resource-tags-filter"                            = "L-CDB85E02"
    "fms/rule-groups-per-waf-policy"                               = "L-F8EEB3E5"
    # IAM
    "iam/customer-managed-policies-per-account" = "L-E95E4862"
    "iam/instance-profiles-per-account"         = "L-6E65F664"
    "iam/managed-policies-per-role"             = "L-0DA4ABF3"
    "iam/managed-policies-per-user"             = "L-4019AD8B"
    "iam/roles-per-account"                     = "L-FE177D64"
    "iam/role-trust-policy-length"              = "L-C07B4B0D"
    # Lambda
    "lambda/concurrent-executions-per-region"            = "L-B99A9384"
    "lambda/function-and-layer-storage-per-region"       = "L-2ACBD22F"
    "lambda/elastic-network-interfaces-per-vpc"          = "L-9FEE3D26"
    "lambda/network-bandwidth-per-execution-environment" = "L-14320ECE"
    # Lambda Custom Runtimes
    "lambda/custom-runtimes-per-region" = "L-9F08B1A8"
    "lambda/versions-per-runtime"       = "L-BB6FBFA0"
    "lambda/aliases-per-runtime"        = "L-F795A0A3"
    # Lambda Managed Instances
    "lambda/capacity-providers-per-region"                                  = "L-F864D568"
    "lambda/managed-instances-async-invocation-throughput"                  = "L-A723F9CC"
    "lambda/managed-instances-dynamodb-throughput-per-event-source-mapping" = "L-7E8754C7"
    "lambda/managed-instances-kinesis-throughput-per-event-source-mapping"  = "L-2EBBB6B4"
    # Lambda Durable Executions
    "lambda/running-durable-executions-per-region"                         = "L-ABBF0CF3"
    "lambda/durable-execution-invocations-per-second"                      = "L-A0D6E196"
    "lambda/checkpoint-durable-execution-requests-per-second"              = "L-DF87A8A6"
    "lambda/delete-durable-execution-requests-per-second"                  = "L-F8D5D6D9"
    "lambda/get-durable-execution-requests-per-second"                     = "L-9B52FC60"
    "lambda/get-durable-execution-history-requests-per-second"             = "L-BA29C22B"
    "lambda/get-durable-execution-state-requests-per-second"               = "L-50EA21A9"
    "lambda/list-durable-executions-by-function-requests-per-second"       = "L-6A3611ED"
    "lambda/pause-durable-execution-requests-per-second"                   = "L-48B9D827"
    "lambda/resume-durable-execution-requests-per-second"                  = "L-A0A6E8A4"
    "lambda/send-durable-execution-callback-failure-requests-per-second"   = "L-88CBC2FA"
    "lambda/send-durable-execution-callback-heartbeat-requests-per-second" = "L-133D658A"
    "lambda/send-durable-execution-callback-success-requests-per-second"   = "L-B82A30EA"
    "lambda/stop-durable-execution-requests-per-second"                    = "L-4C4550DE"
    # Lambda MicroVMs
    "lambda/microvm-images-per-region"                           = "L-942E56BE"
    "lambda/versions-per-microvm-image"                          = "L-F8BECE9C"
    "lambda/concurrent-microvm-image-builds-per-region"          = "L-72E0D058"
    "lambda/allocated-arm64-microvm-memory-per-region"           = "L-CD1C0CC4"
    "lambda/allocated-x86-64-microvm-memory-per-region"          = "L-20EE1DBE"
    "lambda/create-microvm-auth-token-requests-per-second"       = "L-7712260B"
    "lambda/create-microvm-auth-token-requests-per-burst"        = "L-D65D9F16"
    "lambda/create-microvm-shell-auth-token-requests-per-second" = "L-B78D2ECC"
    "lambda/create-microvm-shell-auth-token-requests-per-burst"  = "L-9A5E43A5"
    "lambda/get-microvm-requests-per-second"                     = "L-CE98C9E3"
    "lambda/get-microvm-requests-per-burst"                      = "L-C9C2110E"
    "lambda/resume-microvm-requests-per-second"                  = "L-118C44B3"
    "lambda/resume-microvm-requests-per-burst"                   = "L-25EEC0A4"
    "lambda/run-microvm-requests-per-second"                     = "L-535CA9B6"
    "lambda/run-microvm-requests-per-burst"                      = "L-91B95582"
    "lambda/suspend-microvm-requests-per-second"                 = "L-90045317"
    "lambda/suspend-microvm-requests-per-burst"                  = "L-139F9A48"
    "lambda/terminate-microvm-requests-per-second"               = "L-74787B8A"
    "lambda/terminate-microvm-requests-per-burst"                = "L-2CCA0501"
    # Resource Groups
    "resource-groups/resource-groups-per-account" = "L-2BAA18A0"
    # Route53
    "route53/health-checks-per-region"   = "L-ACB674F3"
    "route53/hosted-zones-per-region"    = "L-4EA4796A"
    "route53/delegation-sets-per-region" = "L-A72C7724"
    # Route53 Profiles
    "route53profiles/private-hosted-zone-associations-per-profile" = "L-BA3424AB"
    "route53profiles/profiles-per-region"                          = "L-D9B2356C"
    "route53profiles/vpc-associations-per-region"                  = "L-9BABD1D7"
    "route53profiles/vpc-endpoint-associations-per-profile"        = "L-0B404E57"
    # SES
    "ses/sending-emails-per-day"    = "L-804C8AE8"
    "ses/sending-emails-per-second" = "L-CDEF9B6B"
    # SSO
    "sso/permission-sets-total"              = "L-B44C7A29"
    "sso/permission-sets-per-aws-account"    = "L-89954265"
    "sso/aws-accounts-or-applications-total" = "L-0299121C"
    # VPC
    "vpc/rules-per-nacl"               = "L-2AEEBF1A"
    "vpc/rules-per-security-group"     = "L-0EA8095F"
    "vpc/security-groups-per-eni"      = "L-2AFB9258"
    "vpc/nat-gateways-per-az"          = "L-FE5A380F"
    "vpc/subnets-per-vpc"              = "L-407747CB"
    "vpc/internet-gateways-per-region" = "L-A4707A72"
    "vpc/vpcs-per-region"              = "L-F678F1CE"
    # VPC IPAM (IP Address Manager)
    "vpc-ipam/ipams-per-region" = "L-F8B4A9E6"
    "vpc-ipam/scopes-per-ipam"  = "L-F493CFD2"
    "vpc-ipam/pools-per-scope"  = "L-7319AFC3"
    "vpc-ipam/cidrs-per-pool"   = "L-0BC051D6"
    "vpc-ipam/pool-depth"       = "L-047C0565"
  }
}

resource "aws_servicequotas_service_quota" "this" {
  for_each = {
    for code, quota in var.service_quotas.requests :
    code => {
      service_code = split("/", code)[0]
      quota_code   = split("/", code)[1]
      value        = quota
    }
  }

  region = var.region

  service_code = each.value.service_code
  quota_code = (
    var.service_quotas.code_translation_enabled
    ? local.quota_codes[each.key]
    : each.value.quota_code
  )
  value = each.value.value
}

resource "aws_servicequotas_auto_management" "this" {
  count = var.service_quotas.auto_management.enabled ? 1 : 0

  region = var.region

  opt_in_level = var.service_quotas.auto_management.level
  opt_in_type  = var.service_quotas.auto_management.type

  exclusion_list = (length(var.service_quotas.auto_management.exclusion_list) > 0
    ? var.service_quotas.auto_management.exclusion_list
    : null
  )
  notification_arn = var.service_quotas.auto_management.notification_configuration
}
