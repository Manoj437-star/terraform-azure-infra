resource "azurerm_public_ip" "this" {
  for_each = var.public_ips

  name                = each.value.name
  resource_group_name = each.value.resource_group_name
  location            = each.value.location

  allocation_method = each.value.allocation_method
  sku               = each.value.sku
  ip_version        = each.value.ip_version
  domain_name_label = each.value.domain_name_label
  tags              = each.value.tags
}

