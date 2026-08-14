resource_groups = {
  rg-dev = {
    name     = "rg-dev"
    location = "Australia East"

    tags = {
      Environment = "Dev"
      Owner       = "Manoj"
    }
  }
}

virtual_networks = {
  vnet-dev = {
    name                = "vnet-dev"
    resource_group_name = "rg-dev"
    location            = "Australia East"

    address_space = [
      "10.1.0.0/16"
    ]

    dns_servers = []

    tags = {
      Environment = "Dev"
    }
  }
}

subnets = {
  snet-app = {
    name                 = "snet-app"
    resource_group_name  = "rg-dev"
    virtual_network_name = "vnet-dev"

    address_prefixes = [
      "10.1.1.0/24"
    ]

    tags = {
      Tier = "app"
    }
  }
}
virtual_machines = {
  vm-app-1 = {
    name                = "vm-app-1"
    resource_group_name = "rg-dev"
    location            = "Australia East"

    subnet_key    = "snet-app"
    public_ip_key = "pip-vm1"

    vm_size = "Standard_B2s_v2"

    admin_username = "azureuser"
    admin_password = "P@ssw0rd1234"

    os_disk = {
      caching              = "ReadWrite"
      storage_account_type = "Premium_LRS"
    }

    source_image_reference = {
      publisher = "Canonical"
      offer     = "0001-com-ubuntu-server-jammy"
      sku       = "22_04-lts-gen2"
      version   = "latest"
    }

    tags = {
      Role    = "app"
      Project = "terraform-demo"
    }
  }
  vm-app-2 = {
    name                = "vm-app-2"
    resource_group_name = "rg-dev"
    location            = "Australia East"

    subnet_key    = "snet-app"
    public_ip_key = "pip-vm2"

    vm_size = "Standard_B2s_v2"

    admin_username = "azureuser"
    admin_password = "P@ssw0rd1234"

    os_disk = {
      caching              = "ReadWrite"
      storage_account_type = "Premium_LRS"
    }

    source_image_reference = {
      publisher = "Canonical"
      offer     = "0001-com-ubuntu-server-jammy"
      sku       = "22_04-lts-gen2"
      version   = "latest"
    }

    tags = {
      Role = "app"
    }
  }
}

public_ips = {
  pip-vm1 = {
    name                = "pip-vm1"
    resource_group_name = "rg-dev"
    location            = "Australia East"

    allocation_method = "Static"
    sku               = "Standard"
    ip_version        = "IPv4"

    domain_name_label = null

    tags = {
      Environment = "Dev"
    }
  }

  pip-vm2 = {
    name                = "pip-vm2"
    resource_group_name = "rg-dev"
    location            = "Australia East"

    allocation_method = "Static"
    sku               = "Standard"
    ip_version        = "IPv4"

    domain_name_label = null

    tags = {
      Environment = "Dev"
    }
  }

  # Load Balancer Public IP
  pip-lb = {
    name                = "pip-lb"
    resource_group_name = "rg-dev"
    location            = "Australia East"

    allocation_method = "Static"
    sku               = "Standard"
    ip_version        = "IPv4"

    domain_name_label = null

    tags = {
      Environment = "Dev"
      Role        = "load-balancer"
    }
  }
}

load_balancers = {
  lb-dev = {
    name                = "lb-dev"
    resource_group_name = "rg-dev"
    location            = "Australia East"
    sku                 = "Standard"

    frontend_ip_configurations = {
      public = {
        name               = "frontend-public"
        public_ip_key      = "pip-lb"
        subnet_key         = null
        private_ip_address = null
      }
    }

    backend_pools = {
      app = {
        name = "backend-app"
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