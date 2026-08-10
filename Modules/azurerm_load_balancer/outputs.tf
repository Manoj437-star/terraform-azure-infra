output "load_balancer_ids" {
  description = "Map of Load Balancer IDs."

  value = {
    for key, lb in azurerm_lb.this :
    key => lb.id
  }
}

output "load_balancer_names" {
  description = "Map of Load Balancer names."

  value = {
    for key, lb in azurerm_lb.this :
    key => lb.name
  }
}

output "frontend_ip_configuration_ids" {
  description = "Map of frontend IP configuration IDs."

  value = {
    for key, frontend in azurerm_lb.this :
    key => {
      for config in frontend.frontend_ip_configuration :
        config.name => config.id
    }
  }
}

output "backend_address_pool_ids" {
  description = "Map of backend address pool IDs."

  value = {
    for key, pool in azurerm_lb_backend_address_pool.this :
    key => pool.id
  }
}

output "probe_ids" {
  description = "Map of Load Balancer health probe IDs."

  value = {
    for key, probe in azurerm_lb_probe.this :
    key => probe.id
  }
}

output "rule_ids" {
  description = "Map of Load Balancing rule IDs."

  value = {
    for key, rule in azurerm_lb_rule.this :
    key => rule.id
  }
}