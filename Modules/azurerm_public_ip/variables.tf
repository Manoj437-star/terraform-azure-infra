variable "public_ips" {
  description = "Map of public IPs to create. Key is logical name."
  type = map(object({
    name                = string
    resource_group_name = string
    location            = string
    allocation_method   = string
    sku                 = optional(string, "Basic")
    ip_version          = optional(string, "IPv4")
    domain_name_label   = optional(string, null)
    tags                = optional(map(string), {})
  }))

  validation {
    condition     = length(var.public_ips) > 0
    error_message = "At least one public IP must be provided in public_ips."
  }
}

