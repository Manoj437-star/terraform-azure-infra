variable "network_interfaces" {
  description = "Map of network interfaces to create. Key is a logical name."
  type = map(object({
    name                = string
    location            = string
    resource_group_name = string
    ip_configuration = object({
      name                          = string
      subnet_id                     = string
      private_ip_address_allocation = optional(string, "Dynamic")
      private_ip_address            = optional(string, null)
      public_ip_address_id          = optional(string, null)
    })
    tags = optional(map(string), {})
  }))

  validation {
    condition     = length(var.network_interfaces) > 0
    error_message = "At least one network interface must be provided in network_interfaces."
  }
}
