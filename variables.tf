variable "accountaccess_entitlements_lookup" {
  description = <<EOT
Map of accountaccess_entitlements_lookup, attributes below
Required:
    - application_arn
Optional:
    - region
    - filter (block):
        - principal_role (optional, block):
            - account_id (optional)
            - principal (optional, block):
                - identity_center (optional, block):
                    - group_id (optional)
                    - user_id (optional)
            - role_arn (optional)
EOT

  type = map(object({
    application_arn = string
    region          = optional(string)
    filter = optional(list(object({
      principal_role = optional(list(object({
        account_id = optional(string)
        principal = optional(list(object({
          identity_center = optional(list(object({
            group_id = optional(string)
            user_id  = optional(string)
          })))
        })))
        role_arn = optional(string)
      })))
    })))
  }))
}

