resource "azurerm_linux_virtual_machine" "this" {
  for_each = var.virtual_machines

  name                            = each.value.name
  location                        = each.value.location
  resource_group_name             = each.value.resource_group_name
  network_interface_ids           = each.value.network_interface_ids
  size                            = each.value.vm_size
  admin_username                  = each.value.admin_username
  admin_password                  = each.value.admin_password
  disable_password_authentication = false

  os_disk {
    caching              = each.value.os_disk.caching
    storage_account_type = each.value.os_disk.storage_account_type
    name                 = format("%s-osdisk", each.value.name)
  }

  source_image_reference {
    publisher = each.value.source_image_reference.publisher
    offer     = each.value.source_image_reference.offer
    sku       = each.value.source_image_reference.sku
    version   = each.value.source_image_reference.version
  }

  tags                = each.value.tags
  availability_set_id = each.value.availability_set_id
}

