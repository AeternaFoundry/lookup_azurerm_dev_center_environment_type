variable "dev_center_environment_type_lookup" {
  description = <<EOT
Map of dev_center_environment_type_lookup, attributes below
Required:
    - dev_center_id
    - name
Optional:
    - timeouts (block):
        - read (optional)
EOT

  type = map(object({
    dev_center_id = string
    name          = string
    timeouts = optional(object({
      read = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.dev_center_environment_type_lookup : (
        can(regex("^[a-zA-Z0-9][a-zA-Z0-9-_.]{2,62}$", v.name))
      )
    ])
    error_message = "must start with an alphanumeric character, may contain alphanumeric characters, dashes, underscores or periods and must be between 3 and 63 characters long"
  }
  # Note: 2 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

