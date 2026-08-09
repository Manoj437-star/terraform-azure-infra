output "subnets" {
  description = "Map of created subnets with attributes."
  value = {
    for k, s in azurerm_subnet.this : k => {
      id                        = s.id
      name                      = s.name
      resource_group_name       = s.resource_group_name
      virtual_network_name      = s.virtual_network_name
      address_prefixes          = s.address_prefixes
      network_security_group_id = s.network_security_group_id
      route_table_id            = s.route_table_id
    }
  }
}

output "ids" {
  description = "Map of subnet ids keyed by logical name."
  value       = { for k, s in azurerm_subnet.this : k => s.id }
}
