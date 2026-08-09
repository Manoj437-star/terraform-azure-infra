output "public_ips" {
  description = "Map of created public IPs with attributes."
  value = {
    for k, p in azurerm_public_ip.this : k => {
      id                  = p.id
      name                = p.name
      resource_group_name = p.resource_group_name
      location            = p.location
      allocation_method   = p.allocation_method
      sku                 = p.sku
      ip_version          = p.ip_version
      domain_name_label   = p.domain_name_label
      tags                = p.tags
    }
  }
}

output "ids" {
  description = "Map of public ip ids keyed by logical name."
  value       = { for k, p in azurerm_public_ip.this : k => p.id }
}
