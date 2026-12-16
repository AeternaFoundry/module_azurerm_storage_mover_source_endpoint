variable "storage_mover_source_endpoints" {
  description = <<EOT
Map of storage_mover_source_endpoints, attributes below
Required:
    - host
    - name
    - storage_mover_id
Optional:
    - description
    - export
    - nfs_version
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    host             = string
    name             = string
    storage_mover_id = string
    description      = optional(string)
    export           = optional(string)
    nfs_version      = optional(string)
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.storage_mover_source_endpoints : (
        can(regex("^[0-9a-zA-Z][-_0-9a-zA-Z]{0,63}$", v.name))
      )
    ])
    error_message = "The name must be between 1 and 64 characters in length, begin with a letter or number, and may contain letters, numbers, dashes and underscore."
  }
  validation {
    condition = alltrue([
      for k, v in var.storage_mover_source_endpoints : (
        can(regex("^(/[^/]+/[^/]+)+$", v.storage_mover_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.storage_mover_source_endpoints : (
        length(v.host) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.storage_mover_source_endpoints : (
        v.export == null || (length(v.export) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.storage_mover_source_endpoints : (
        v.nfs_version == null || (contains(["NFSauto", "NFSv4", "NFSv3"], v.nfs_version))
      )
    ])
    error_message = "must be one of: \"NFSauto\", \"NFSv4\", \"NFSv3\""
  }
  validation {
    condition = alltrue([
      for k, v in var.storage_mover_source_endpoints : (
        v.description == null || (length(v.description) > 0)
      )
    ])
    error_message = "must not be empty"
  }
}

