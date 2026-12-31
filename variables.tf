variable "iotcentral_applications" {
  description = <<EOT
Map of iotcentral_applications, attributes below
Required:
    - location
    - name
    - resource_group_name
    - sub_domain
Optional:
    - display_name
    - public_network_access_enabled
    - sku
    - tags
    - template
    - identity (block):
        - type (required)
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    location                      = string
    name                          = string
    resource_group_name           = string
    sub_domain                    = string
    display_name                  = optional(string)
    public_network_access_enabled = optional(bool)
    sku                           = optional(string)
    tags                          = optional(map(string))
    template                      = optional(string)
    identity = optional(object({
      type = string
    }))
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.iotcentral_applications : (
        can(regex("^[a-z\\d][a-z\\d-]{0,61}[a-z\\d]$", v.name))
      )
    ])
    error_message = "may only contain lowercase alphanumeric characters and dashes, length between 2-63, and must start and end with an alphanumeric character"
  }
  validation {
    condition = alltrue([
      for k, v in var.iotcentral_applications : (
        length(trimspace(v.location)) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.iotcentral_applications : (
        length(v.resource_group_name) <= 90
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) > 90]"
  }
  validation {
    condition = alltrue([
      for k, v in var.iotcentral_applications : (
        !endswith(v.resource_group_name, ".")
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must not end with \".\"]"
  }
  validation {
    condition = alltrue([
      for k, v in var.iotcentral_applications : (
        length(v.resource_group_name) != 0
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) == 0]"
  }
  validation {
    condition = alltrue([
      for k, v in var.iotcentral_applications : (
        can(regex("^[-\\w._()]+$", v.resource_group_name))
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must match ^[-\\w._()]+$]"
  }
  validation {
    condition = alltrue([
      for k, v in var.iotcentral_applications : (
        can(regex("^[a-z\\d][a-z\\d-]{0,61}[a-z\\d]$", v.sub_domain))
      )
    ])
    error_message = "may only contain lowercase alphanumeric characters and dashes, length between 2-63, and must start and end with an alphanumeric character"
  }
  validation {
    condition = alltrue([
      for k, v in var.iotcentral_applications : (
        v.display_name == null || (can(regex("^.{1,200}$", v.display_name)))
      )
    ])
    error_message = "length should between 1~200"
  }
  validation {
    condition = alltrue([
      for k, v in var.iotcentral_applications : (
        v.identity == null || (contains(["SystemAssigned"], v.identity.type))
      )
    ])
    error_message = "must be one of: \"SystemAssigned\""
  }
  validation {
    condition = alltrue([
      for k, v in var.iotcentral_applications : (
        v.sku == null || (contains(["ST1", "ST2", "ST0"], v.sku))
      )
    ])
    error_message = "must be one of: \"ST1\", \"ST2\", \"ST0\""
  }
  validation {
    condition = alltrue([
      for k, v in var.iotcentral_applications : (
        v.template == null || (can(regex("^.{1,50}$", v.template)))
      )
    ])
    error_message = "length should between 1~50"
  }
  validation {
    condition = alltrue([
      for k, v in var.iotcentral_applications : (
        v.tags == null || (length(v.tags) <= 50)
      )
    ])
    error_message = "[from tags.Validate: invalid when len(value) > 50]"
  }
  # Note: 3 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

