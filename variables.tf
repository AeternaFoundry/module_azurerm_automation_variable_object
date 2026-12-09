variable "automation_variable_objects" {
  description = <<EOT
Map of automation_variable_objects, attributes below
Required:
    - automation_account_name
    - name
    - resource_group_name
Optional:
    - description
    - encrypted
    - value
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    automation_account_name = string
    name                    = string
    resource_group_name     = string
    description             = optional(string)
    encrypted               = optional(bool)
    value                   = optional(string)
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
}

