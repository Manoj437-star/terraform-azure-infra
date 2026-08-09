variable "virtual_networks" {
  description = "Map of virtual networks to create. Key is a logical name."
  type = map(object({
    name                = string
    resource_group_name = string
    location            = string
    address_space       = list(string)
    dns_servers         = optional(list(string), [])
    tags                = optional(map(string), {})
  }))

  validation {
    condition     = length(var.virtual_networks) > 0
    error_message = "At least one virtual network must be provided in virtual_networks."
  }
}

