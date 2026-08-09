output "virtual_networks" {
  description = "Map of created virtual networks with attributes."
  value = {
    for k, vnet in azurerm_virtual_network.this : k => {
      id                  = vnet.id
      name                = vnet.name
      resource_group_name = vnet.resource_group_name
      location            = vnet.location
      address_space       = vnet.address_space
      dns_servers         = vnet.dns_servers
      tags                = vnet.tags
    }
  }
}

output "ids" {
  description = "Map of virtual network ids keyed by logical name."
  value       = { for k, vnet in azurerm_virtual_network.this : k => vnet.id }
}
