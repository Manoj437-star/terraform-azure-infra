variable "subnets" {
  description = "Map of subnets to create. Key is a logical name."
  type = map(object({
    name                      = string
    resource_group_name       = string
    virtual_network_name      = string
    address_prefixes          = list(string)
    service_endpoints         = optional(list(string), [])
    network_security_group_id = optional(string, null)
    route_table_id            = optional(string, null)
    tags                      = optional(map(string), {})
  }))

  validation {
    condition     = length(var.subnets) > 0
    error_message = "At least one subnet must be provided in subnets."
  }
}

