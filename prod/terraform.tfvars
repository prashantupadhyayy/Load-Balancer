rgs = {
  prodrg1 = {
    name     = "prod-gssinfra"
    location = "westus"
  }
}

stgs = {
  prodstg1 = {
    name                     = "prodgssstorage"
    location                 = "westus"
    resource_group_key       = "prodrg1"
    account_tier             = "Standard"
    account_replication_type = "LRS"
  }
}

vnets = {
  prodvnet1 = {
    name               = "gss-prod-vnet"
    location           = "westus"
    resource_group_key = "prodrg1"
    address_space      = ["10.0.0.0/16"]
    dns_servers        = ["10.0.0.4", "10.0.0.5"]
  }
}

subnets = {
  prodsubnet1 = {
    name               = "gss-prod-subnet"
    location           = "westus"
    vnet_key           = "prodvnet1"
    resource_group_key = "prodrg1"
    address_prefixes   = ["10.0.0.0/24"]
  }
}

NICs = {
  prodNIC1 = {
    name               = "gss-prod-nic"
    location           = "westus"
    resource_group_key = "prodrg1"
    subnet_key         = "prodsubnet1"
    ip_name            = "gss-prod-ip"
    public_ip_key      = "prodpublic_ip1"
  }
}


NSGs = {
  prodNSG1 = {
    name               = "gss-prod-nsg"
    location           = "westus"
    resource_group_key = "prodrg1"
    security_rule = {
      name                       = "gss-prod-Security-Rule"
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
  prodpublic_ip1 = {
    name               = "gss-prod-ip"
    location           = "westus"
    resource_group_key = "prodrg1"
    allocation_method  = "Static"
  }
}

load_balancers = {
  prodloadbalancer = {
    lb_name               = "gss-prod-loadbalancer"
    location              = "westus"
    resource_group_key    = "prodrg1"
    frontend_ip           = "gss-prod-frontend-ip"
    public_ip_key         = "prodpublic_ip1"
    backend_pool_name     = "gss-prod-backend-pool"
    probe_name            = "gss-prod-probe"
    lb_rule_name          = "gss-prod-lb-rule"
    ip_configuration_name = "ipconfig1"
    nic_key               = "prodNIC1"
  }
}


vms = {
  prodvm1 = {
    name                 = "gss-prod-vm"
    location             = "westus"
    resource_group_key   = "prodrg1"
    nic_key              = "prodNIC1"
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


