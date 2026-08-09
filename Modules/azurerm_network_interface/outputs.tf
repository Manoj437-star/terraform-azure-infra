output "network_interfaces" {
  description = "Map of created network interfaces with attributes."
  value = {
    for k, nic in azurerm_network_interface.this : k => {
      id                  = nic.id
      name                = nic.name
      location            = nic.location
      resource_group_name = nic.resource_group_name
      ip_configuration    = nic.ip_configuration
      tags                = nic.tags
    }
  }
}

output "ids" {
  description = "Map of network interface ids keyed by logical name."
  value       = { for k, nic in azurerm_network_interface.this : k => nic.id }
}
