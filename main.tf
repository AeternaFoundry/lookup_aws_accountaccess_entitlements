data "aws_accountaccess_entitlements" "accountaccess_entitlements_lookup" {
  for_each = var.accountaccess_entitlements_lookup

  application_arn = each.value.application_arn
  region          = each.value.region

  dynamic "filter" {
    for_each = each.value.filter != null ? each.value.filter : []
    content {
      dynamic "principal_role" {
        for_each = filter.value.principal_role != null ? filter.value.principal_role : []
        content {
          account_id = principal_role.value.account_id
          dynamic "principal" {
            for_each = principal_role.value.principal != null ? principal_role.value.principal : []
            content {
              dynamic "identity_center" {
                for_each = principal.value.identity_center != null ? principal.value.identity_center : []
                content {
                  group_id = identity_center.value.group_id
                  user_id  = identity_center.value.user_id
                }
              }
            }
          }
          role_arn = principal_role.value.role_arn
        }
      }
    }
  }
}

