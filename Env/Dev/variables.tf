variable "resource_groups" {
  description = "Map of resource groups to create in this environment."

  type = map(object({
    name     = string
    location = string
    tags     = optional(map(string), {})
  }))
}

variable "virtual_networks" {
  description = "Map of virtual networks to create."

  type = map(object({
    name                = string
    resource_group_name = string
    location            = string
    address_space       = list(string)
    dns_servers         = optional(list(string), [])
    tags                = optional(map(string), {})
  }))
}

variable "subnets" {
  description = "Map of subnets to create."

  type = map(object({
    name                      = string
    resource_group_name       = string
    virtual_network_name      = string
    address_prefixes          = list(string)
    network_security_group_id = optional(string, null)
    route_table_id            = optional(string, null)
    tags                      = optional(map(string), {})
  }))
}

variable "public_ips" {
  description = "Map of public IPs to create."

  type = map(object({
    name                = string
    resource_group_name = string
    location            = string
    allocation_method   = string
    sku                 = optional(string, "Standard")
    ip_version          = optional(string, "IPv4")
    domain_name_label   = optional(string, null)
    tags                = optional(map(string), {})
  }))
}

variable "virtual_machines" {
  description = "Map of virtual machines to create."

  type = map(object({
    name                = string
    resource_group_name = string
    location            = string

    subnet_key    = string
    public_ip_key = string

    vm_size = optional(string, "Standard_B2s")

    admin_username = string
    admin_password = string

    os_disk = optional(object({
      caching              = optional(string, "ReadWrite")
      storage_account_type = optional(string, "Premium_LRS")
      }), {
      caching              = "ReadWrite"
      storage_account_type = "Premium_LRS"
    })

    source_image_reference = object({
      publisher = string
      offer     = string
      sku       = string
      version   = string
    })

    tags = optional(map(string), {})
  }))
}