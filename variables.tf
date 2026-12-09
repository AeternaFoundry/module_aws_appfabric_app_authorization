variable "appfabric_app_authorizations" {
  description = <<EOT
Map of appfabric_app_authorizations, attributes below
Required:
    - app
    - app_bundle_arn
    - auth_type
Optional:
    - region
    - tags
    - credential (block):
        - api_key_credential (optional, block):
            - api_key (required)
        - oauth2_credential (optional, block):
            - client_id (required)
            - client_secret (required)
    - tenant (block):
        - tenant_display_name (required)
        - tenant_identifier (required)
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - update (optional)
EOT

  type = map(object({
    app            = string
    app_bundle_arn = string
    auth_type      = string
    region         = optional(string)
    tags           = optional(map(string))
    credential = optional(list(object({
      api_key_credential = optional(list(object({
        api_key = string
      })))
      oauth2_credential = optional(list(object({
        client_id     = string
        client_secret = string
      })))
    })))
    tenant = optional(list(object({
      tenant_display_name = string
      tenant_identifier   = string
    })))
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      update = optional(string)
    }))
  }))
}

