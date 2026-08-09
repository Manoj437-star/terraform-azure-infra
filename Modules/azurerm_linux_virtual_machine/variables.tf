variable "virtual_machines" {
  description = "Map of linux VMs to create. Key is logical name."
  type = map(object({
    name                  = string
    resource_group_name   = string
    location              = string
    network_interface_ids = list(string)
    vm_size               = optional(string, "Standard_DS1_v2")
    admin_username        = string
    admin_password        = string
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
    availability_set_id = optional(string, null)
    tags                = optional(map(string), {})
  }))

  validation {
    condition     = length(var.virtual_machines) > 0
    error_message = "At least one virtual machine must be provided in virtual_machines."
  }
}

