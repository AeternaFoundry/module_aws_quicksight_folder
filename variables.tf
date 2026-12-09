variable "quicksight_folders" {
  description = <<EOT
Map of quicksight_folders, attributes below
Required:
    - folder_id
Optional:
    - aws_account_id
    - folder_type
    - name
    - parent_folder_arn
    - region
    - tags
    - tags_all
    - permissions (block):
        - actions (required)
        - principal (required)
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    folder_id         = string
    aws_account_id    = optional(string)
    folder_type       = optional(string)
    name              = optional(string)
    parent_folder_arn = optional(string)
    region            = optional(string)
    tags              = optional(map(string))
    tags_all          = optional(map(string))
    permissions = optional(list(object({
      actions   = set(string)
      principal = string
    })))
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.quicksight_folders : (
        v.permissions == null || (length(v.permissions) <= 64)
      )
    ])
    error_message = "Each permissions list must contain at most 64 items"
  }
  validation {
    condition = alltrue([
      for k, v in var.quicksight_folders : (
        (length(v.folder_id) >= 1 && length(v.folder_id) <= 2048)
      )
    ])
    error_message = "all of: must be between 1 and 2048 characters (1 further check(s) enforced by the provider, not mirrored here)"
  }
  # Note: 4 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

