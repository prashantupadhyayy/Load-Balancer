rgs = {
  devrg1 = {
    name     = "dev-gssinfra"
    location = "eastus"
  }
}

stgs = {
  devstg1 = {
    name                     = "devgssstg"
    location                 = "eastus"
    resource_group_key       = "devrg1"
    account_tier             = "Standard"
    account_replication_type = "LRS"
  }
}

vnets = {
  devvnet1 = {
    name               = "gss-dev-vnet"
    location           = "eastus"
    resource_group_key = "devrg1"
    address_space      = ["10.0.0.0/16"]
    dns_servers        = ["10.0.0.4", "10.0.0.5"]
  }
}

subnets = {
  devsubnet1 = {
    name               = "gss-dev-subnet"
    location           = "eastus"
    vnet_key           = "devvnet1"
    resource_group_key = "devrg1"
    address_prefixes   = ["10.0.0.0/24"]
  }
}

NICs = {
  devNIC1 = {
    name               = "gss-dev-nic"
    location           = "eastus"
    resource_group_key = "devrg1"
    subnet_key         = "devsubnet1"
    ip_name            = "gss-dev-ip"
    public_ip_key      = "devpublic_ip1"
  }
}


NSGs = {
  devNSG1 = {
    name               = "gss-dev-nsg"
    location           = "eastus"
    resource_group_key = "devrg1"
    security_rule = {
      name                       = "gss-dev-Security-Rule"
      priority                   = 100
      direction                  = "Inbound"
      access                     = "Allow"
      protocol                   = "Tcp"
      source_port_range          = "*"
      destination_port_range     = "*"
      source_address_prefix      = "*"
      destination_address_prefix = "*"
    }
  }
}

public_ips = {
  devpublic_ip1 = {
    name               = "gss-dev-ip"
    location           = "eastus"
    resource_group_key = "devrg1"
    allocation_method  = "Static"
  }
}

load_balancers = {
  devloadbalancer = {
    lb_name               = "gss-dev-loadbalancer"
    location              = "eastus"
    resource_group_key    = "devrg1"
    frontend_ip           = "gss-dev-frontend-ip"
    public_ip_key         = "devpublic_ip1"
    backend_pool_name     = "gss-dev-backend-pool"
    probe_name            = "gss-dev-probe"
    lb_rule_name          = "gss-dev-lb-rule"
    ip_configuration_name = "ipconfig1"
    nic_key               = "devNIC1"
  }
}


vms = {
  devvm1 = {
    name                 = "gss-dev-vm"
    location             = "eastus"
    resource_group_key   = "devrg1"
    nic_key              = "devNIC1"
    admin_username       = "gssadmin"
    admin_password       = "gssadmin1234@1234"
    publisher            = "Canonical"
    offer                = "0001-com-ubuntu-server-jammy"
    sku                  = "22_04-lts"
    version              = "v1.0"
    size                 = "Standard_F2"
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
  }
}


