variable "load_balancers" {
  description = "Map of Azure Load Balancers to create. Key is a logical name."

  type = map(object({
    name                = string
    resource_group_name = string
    location            = string
    sku                 = optional(string, "Standard")

    frontend_ip_configurations = map(object({
      name                 = string
      public_ip_address_id = optional(string, null)
      subnet_id            = optional(string, null)
      private_ip_address   = optional(string, null)
    }))

    backend_pools = map(object({
      name = string
    }))

    backend_pool_associations = map(object({
      backend_pool_name     = string
      network_interface_id  = string
      ip_configuration_name = string
    }))

    probes = map(object({
      name                = string
      protocol            = string
      port                = number
      request_path        = optional(string, null)
      interval_in_seconds = optional(number, 15)
      number_of_probes    = optional(number, 2)
    }))

    rules = map(object({
      name                           = string
      protocol                       = string
      frontend_port                  = number
      backend_port                   = number
      frontend_ip_configuration_name = string
      backend_pool_name              = string
      probe_name                     = string
      idle_timeout_in_minutes        = optional(number, 4)
      enable_floating_ip             = optional(bool, false)
    }))

    tags = optional(map(string), {})
  }))

  validation {
    condition     = length(var.load_balancers) > 0
    error_message = "At least one load balancer must be provided in load_balancers."
  }
}