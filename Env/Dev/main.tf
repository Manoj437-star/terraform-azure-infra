module "resource_group" {
  source = "../../Modules/azurerm_resource_group"

  resource_groups = var.resource_groups
}

module "virtual_network" {
  depends_on = [module.resource_group]
  source     = "../../Modules/azurerm_virtual_network"

  virtual_networks = var.virtual_networks
}

module "subnet" {
  depends_on = [module.virtual_network]
  source     = "../../Modules/azurerm_subnet"

  subnets = var.subnets
}

module "public_ip" {
  depends_on = [module.resource_group]
  source     = "../../Modules/azurerm_public_ip"

  public_ips = var.public_ips
}

module "network_interface" {
  source = "../../Modules/azurerm_network_interface"

  network_interfaces = {
    for vm_key, vm in var.virtual_machines : vm_key => {
      name                = vm.name
      location            = vm.location
      resource_group_name = vm.resource_group_name

      ip_configuration = {
        name                          = "internal"
        subnet_id                     = module.subnet.ids[vm.subnet_key]
        private_ip_address_allocation = "Dynamic"
        private_ip_address            = null
        public_ip_address_id          = module.public_ip.ids[vm.public_ip_key]
      }

      tags = vm.tags
    }
  }
}

module "linux_vm" {
  source = "../../Modules/azurerm_linux_virtual_machine"

  virtual_machines = {
    for vm_key, vm in var.virtual_machines : vm_key => {
      name                   = vm.name
      location               = vm.location
      resource_group_name    = vm.resource_group_name
      network_interface_ids  = [module.network_interface.ids[vm_key]]
      vm_size                = vm.vm_size
      admin_username         = vm.admin_username
      admin_password         = vm.admin_password
      os_disk                = vm.os_disk
      source_image_reference = vm.source_image_reference
      tags                   = vm.tags
    }
  }
}
module "load_balancer" {
  source = "../../Modules/azurerm_load_balancer"

  load_balancers = {
    lb-dev = {
      name                = "lb-dev"
      resource_group_name = "rg-dev"
      location            = "Australia East"
      sku                 = "Standard"

      frontend_ip_configurations = {
        public = {
          name                 = "frontend-public"
          public_ip_address_id = module.public_ip.ids["pip-lb"]
          subnet_id            = null
          private_ip_address   = null
        }
      }

      backend_pools = {
        app = {
          name = "backend-app"
        }
      }

      backend_pool_associations = {
        vm1 = {
          backend_pool_name     = "app"
          network_interface_id  = module.network_interface.ids["vm-app-1"]
          ip_configuration_name = "internal"
        }

        vm2 = {
          backend_pool_name     = "app"
          network_interface_id  = module.network_interface.ids["vm-app-2"]
          ip_configuration_name = "internal"
        }
      }

      probes = {
        http = {
          name                = "http-probe"
          protocol            = "Http"
          port                = 80
          request_path        = "/"
          interval_in_seconds = 15
          number_of_probes    = 2
        }
      }

      rules = {
        http = {
          name                           = "http-rule"
          protocol                       = "Tcp"
          frontend_port                  = 80
          backend_port                   = 80
          frontend_ip_configuration_name = "frontend-public"
          backend_pool_name              = "app"
          probe_name                     = "http"
          idle_timeout_in_minutes        = 4
        }
      }

      tags = {
        Environment = "Dev"
        Role        = "load-balancer"
      }
    }
  }
}