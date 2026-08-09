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

public_ips = {
  pip-vm1 = {
    name                = "pip-vm1"
    resource_group_name = "rg-dev"
    location            = "Australia East"

    allocation_method = "Static"
    sku               = "Standard"
    ip_version        = "IPv4"

    # DNS ki zarurat nahi hai
    domain_name_label = null

    tags = {
      Environment = "Dev"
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
      Role = "app"
    }
  }
}