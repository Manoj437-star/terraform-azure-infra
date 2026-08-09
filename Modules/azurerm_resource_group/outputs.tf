output "resource_groups" {
  description = "Map of created resource groups with attributes."
  value = {
    for k, rg in azurerm_resource_group.this : k => {
      id       = rg.id
      name     = rg.name
      location = rg.location
      tags     = rg.tags
    }
  }
}

output "ids" {
  description = "Map of resource group ids keyed by logical name."
  value       = { for k, rg in azurerm_resource_group.this : k => rg.id }
  sensitive   = false
}
