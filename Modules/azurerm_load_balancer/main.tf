resource "azurerm_lb" "this" {
  for_each = var.load_balancers

  name                = each.value.name
  location            = each.value.location
  resource_group_name = each.value.resource_group_name
  sku                 = each.value.sku

  dynamic "frontend_ip_configuration" {
    for_each = each.value.frontend_ip_configurations

    content {
      name                 = frontend_ip_configuration.value.name
      public_ip_address_id = frontend_ip_configuration.value.public_ip_address_id
      subnet_id            = frontend_ip_configuration.value.subnet_id
      private_ip_address   = frontend_ip_configuration.value.private_ip_address
    }
  }

  tags = each.value.tags
}


resource "azurerm_lb_backend_address_pool" "this" {
  for_each = {
    for item in flatten([
      for lb_key, lb in var.load_balancers : [
        for pool_key, pool in lb.backend_pools : {
          key               = "${lb_key}-${pool_key}"
          load_balancer_key = lb_key
          name              = pool.name
        }
      ]
    ]) : item.key => item
  }

  name            = each.value.name
  loadbalancer_id = azurerm_lb.this[each.value.load_balancer_key].id
}


resource "azurerm_lb_probe" "this" {
  for_each = {
    for item in flatten([
      for lb_key, lb in var.load_balancers : [
        for probe_key, probe in lb.probes : {
          key                 = "${lb_key}-${probe_key}"
          load_balancer_key   = lb_key
          name                = probe.name
          protocol            = probe.protocol
          port                = probe.port
          request_path        = probe.request_path
          interval_in_seconds = probe.interval_in_seconds
          number_of_probes    = probe.number_of_probes
        }
      ]
    ]) : item.key => item
  }

  name                = each.value.name
  loadbalancer_id     = azurerm_lb.this[each.value.load_balancer_key].id
  protocol            = each.value.protocol
  port                = each.value.port
  request_path        = each.value.request_path
  interval_in_seconds = each.value.interval_in_seconds
  number_of_probes    = each.value.number_of_probes
}


resource "azurerm_lb_rule" "this" {
  for_each = {
    for item in flatten([
      for lb_key, lb in var.load_balancers : [
        for rule_key, rule in lb.rules : {
          key                            = "${lb_key}-${rule_key}"
          load_balancer_key              = lb_key
          name                           = rule.name
          protocol                       = rule.protocol
          frontend_port                  = rule.frontend_port
          backend_port                   = rule.backend_port
          frontend_ip_configuration_name = rule.frontend_ip_configuration_name
          backend_pool_name              = rule.backend_pool_name
          probe_name                     = rule.probe_name
          idle_timeout_in_minutes        = rule.idle_timeout_in_minutes
        }
      ]
    ]) : item.key => item
  }

  name                           = each.value.name
  loadbalancer_id                = azurerm_lb.this[each.value.load_balancer_key].id
  protocol                       = each.value.protocol
  frontend_port                  = each.value.frontend_port
  backend_port                   = each.value.backend_port
  frontend_ip_configuration_name = each.value.frontend_ip_configuration_name

  backend_address_pool_ids = [
    azurerm_lb_backend_address_pool.this[
      "${each.value.load_balancer_key}-${each.value.backend_pool_name}"
    ].id
  ]

  probe_id = azurerm_lb_probe.this[
    "${each.value.load_balancer_key}-${each.value.probe_name}"
  ].id

  idle_timeout_in_minutes = each.value.idle_timeout_in_minutes
}


resource "azurerm_network_interface_backend_address_pool_association" "this" {
  for_each = {
    for item in flatten([
      for lb_key, lb in var.load_balancers : [
        for association_key, association in lb.backend_pool_associations : {
          key                     = "${lb_key}-${association_key}"
          load_balancer_key       = lb_key
          backend_pool_name       = association.backend_pool_name
          network_interface_id    = association.network_interface_id
          ip_configuration_name   = association.ip_configuration_name
        }
      ]
    ]) : item.key => item
  }

  network_interface_id  = each.value.network_interface_id
  ip_configuration_name = each.value.ip_configuration_name

  backend_address_pool_id = azurerm_lb_backend_address_pool.this[
    "${each.value.load_balancer_key}-${each.value.backend_pool_name}"
  ].id
}