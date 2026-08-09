output "virtual_machines" {
  description = "Map of created VMs with attributes."
  value = {
    for k, vm in azurerm_linux_virtual_machine.this : k => {
      id                    = vm.id
      name                  = vm.name
      location              = vm.location
      resource_group_name   = vm.resource_group_name
      size                  = vm.size
      network_interface_ids = vm.network_interface_ids
      tags                  = vm.tags
    }
  }
}

output "ids" {
  description = "Map of VM ids keyed by logical name."
  value       = { for k, vm in azurerm_linux_virtual_machine.this : k => vm.id }
}
