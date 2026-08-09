output "resource_groups" {
  value = module.resource_group.resource_groups
}

output "virtual_networks" {
  value = module.virtual_network.virtual_networks
}

output "subnets" {
  value = module.subnet.subnets
}

output "public_ips" {
  value = module.public_ip.public_ips
}

output "network_interfaces" {
  value = module.network_interface.network_interfaces
}

output "virtual_machines" {
  value = module.linux_vm.virtual_machines
}
