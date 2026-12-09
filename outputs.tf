output "accountaccess_entitlements_lookup_application_arn" {
  description = "Map of application_arn values across all accountaccess_entitlements_lookup, keyed the same as var.accountaccess_entitlements_lookup except keys with no application_arn are omitted"
  value       = { for k, v in data.aws_accountaccess_entitlements.accountaccess_entitlements_lookup : k => v.application_arn if v.application_arn != null && length(v.application_arn) > 0 }
}
output "accountaccess_entitlements_lookup_entitlements" {
  description = "Map of entitlements values across all accountaccess_entitlements_lookup, keyed the same as var.accountaccess_entitlements_lookup except keys with no entitlements are omitted"
  value       = { for k, v in data.aws_accountaccess_entitlements.accountaccess_entitlements_lookup : k => v.entitlements if v.entitlements != null && length(v.entitlements) > 0 }
}
output "accountaccess_entitlements_lookup_filter" {
  description = "Map of filter values across all accountaccess_entitlements_lookup, keyed the same as var.accountaccess_entitlements_lookup except keys with no filter are omitted"
  value       = { for k, v in data.aws_accountaccess_entitlements.accountaccess_entitlements_lookup : k => v.filter if v.filter != null && length(v.filter) > 0 }
}
output "accountaccess_entitlements_lookup_region" {
  description = "Map of region values across all accountaccess_entitlements_lookup, keyed the same as var.accountaccess_entitlements_lookup except keys with no region are omitted"
  value       = { for k, v in data.aws_accountaccess_entitlements.accountaccess_entitlements_lookup : k => v.region if v.region != null && length(v.region) > 0 }
}

