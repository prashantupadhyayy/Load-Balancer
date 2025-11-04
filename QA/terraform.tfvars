rgs = {
  qarg1 = {
    name     = "qa-gssinfra"
    location = "centralindia"
  }
}

stgs = {
  qastg1 = {
    name                     = "qagssstg"
    location                 = "centralindia"
    resource_group_key       = "qarg1"
    account_tier             = "Standard"
    account_replication_type = "LRS"
  }
}

vnets = {
  qavnet1 = {
    name               = "gss-qa-vnet"
    location           = "centralindia"
    resource_group_key = "qarg1"
    address_space      = ["10.0.0.0/16"]
    dns_servers        = ["10.0.0.4", "10.0.0.5"]
  }
}

subnets = {
  qasubnet1 = {
    name               = "gss-qa-subnet"
    location           = "centralindia"
    vnet_key           = "qavnet1"
    resource_group_key = "qarg1"
    address_prefixes   = ["10.0.0.0/24"]
  }
}

NICs = {
  qaNIC1 = {
    name               = "gss-qa-nic"
    location           = "centralindia"
    resource_group_key = "qarg1"
    subnet_key         = "qasubnet1"
    ip_name            = "gss-qa-ip"
    public_ip_key      = "qapublic_ip1"
  }
}


NSGs = {
  qaNSG1 = {
    name               = "gss-qa-nsg"
    location           = "centralindia"
    resource_group_key = "qarg1"
    security_rule = {
      name                       = "gss-qa-Security-Rule"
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
  qapublic_ip1 = {
    name               = "gss-qa-ip"
    location           = "centralindia"
    resource_group_key = "qarg1"
    allocation_method  = "Static"
  }
}

load_balancers = {
  qaloadbalancer = {
    lb_name               = "gss-qa-loadbalancer"
    location              = "centralindia"
    resource_group_key    = "qarg1"
    frontend_ip           = "gss-qa-frontend-ip"
    public_ip_key         = "qapublic_ip1"
    backend_pool_name     = "gss-qa-backend-pool"
    probe_name            = "gss-qa-probe"
    lb_rule_name          = "gss-qa-lb-rule"
    ip_configuration_name = "ipconfig1"
    nic_key               = "qaNIC1"
  }
}


vms = {
  qavm1 = {
    name                 = "gss-qa-vm"
    location             = "centralindia"
    resource_group_key   = "qarg1"
    nic_key              = "qaNIC1"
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


