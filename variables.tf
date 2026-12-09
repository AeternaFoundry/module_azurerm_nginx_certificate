variable "nginx_certificates" {
  description = <<EOT
Map of nginx_certificates, attributes below
Required:
    - certificate_virtual_path
    - key_vault_secret_id
    - key_virtual_path
    - name
    - nginx_deployment_id
Optional:
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    certificate_virtual_path = string
    key_vault_secret_id      = string
    key_virtual_path         = string
    name                     = string
    nginx_deployment_id      = string
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.nginx_certificates : (
        length(v.name) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.nginx_certificates : (
        length(v.key_virtual_path) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.nginx_certificates : (
        length(v.certificate_virtual_path) > 0
      )
    ])
    error_message = "must not be empty"
  }
  # Note: 4 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

