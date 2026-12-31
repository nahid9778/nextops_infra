rgs = {
  rg1 = {
    name       = "dev-rg"
    location   = "Japan East"
    managed_by = "Ali"
    tags = {
      env  = "dev"
      team = "dev-team"
    }
  }
}

vnets = {
  vnet1 = {
    name                = "dev-vnet"
    location            = "Japan East"
    resource_group_name = "dev-rg"
    address_space       = ["10.0.0.0/16"]

    subnets = {
      subnet1 = {
        name             = "dev-subnet"
        address_prefixes = ["10.0.1.0/24"]
      }
    }
  }
}

pip = {}

nsgs = {
  nsg1 = {
    name                = "dev-nsg"
    location            = "Japan East"
    resource_group_name = "dev-rg"
    tags = {
      env  = "dev"
      team = "dev-team"
    }
    security_rules = {
      ssh = {
        name                       = "Allow-SSH"
        priority                   = 100
        direction                  = "Inbound"
        access                     = "Allow"
        protocol                   = "Tcp"
        source_port_range          = "*"
        destination_port_range     = "22"
        source_address_prefix      = "*"
        destination_address_prefix = "*"
      }
      http = {
        name                       = "Allow-HTTP"
        priority                   = 110
        direction                  = "Inbound"
        access                     = "Allow"
        protocol                   = "Tcp"
        source_port_range          = "*"
        destination_port_range     = "80"
        source_address_prefix      = "*"
        destination_address_prefix = "*"
      }
    }
  }
}

nsg_associations = {
  assoc1 = {
    resource_group_name         = "dev-rg"
    nic_name                    = "dev-nic"
    network_security_group_name = "dev-nsg"
  }
}

nic = {
  nic1 = {
    name                 = "dev-nic"
    location             = "Japan East"
    resource_group_name  = "dev-rg"
    subnet_name          = "dev-subnet"
    virtual_network_name = "dev-vnet"
    auxiliary_sku        = "None"
    auxiliary_mode       = "None"
    ip_configurations = {
      ip1 = {
        name                          = "internal"
        private_ip_address_allocation = "Dynamic"
      }
    }
  }
}

vms = {
  vm1 = {
    vm_name             = "dev-vm"
    resource_group_name = "dev-rg"
    location            = "Japan East"
    size                = "Standard_B1s"
    nic_name            = "dev-nic"
    admin_username      = "vm"
    admin_password      = "password@1001"
    os_disk = [
      {
        caching              = "ReadWrite"
        storage_account_type = "Standard_LRS"
      }
    ]
    source_image_reference = [
      {
        publisher = "Canonical"
        offer     = "0001-com-ubuntu-server-jammy"
        sku       = "22_04-lts"
        version   = "latest"
      }
    ]
  }
}
