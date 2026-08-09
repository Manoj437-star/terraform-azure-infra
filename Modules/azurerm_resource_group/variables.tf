variable "resource_groups" {
  description = "Map of resource groups to create. Key is a logical name."
  type = map(object({
    name     = string
    location = string
    tags     = optional(map(string), {})
  }))

  validation {
    condition     = length(var.resource_groups) > 0
    error_message = "At least one resource group must be provided in resource_groups."
  }
}

