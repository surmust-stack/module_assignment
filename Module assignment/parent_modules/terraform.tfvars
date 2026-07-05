resource_groups = {
  rg1 = {
    name     = "rg1"
    location = "Australia East"
  }
  rg2 = {
    name     = "rg2"
    location = "Australia East"
  }
}

virtual_networks = {
  vnet1 = {
    name                = "vnet1"
    location            = "Australia East"
    resource_group_name = "rg1"
    address_space       = ["10.0.0.0/16"]
  }
  vnet2 = {
    name                = "vnet2"
    location            = "Australia East"
    resource_group_name = "rg1"
    address_space       = ["10.1.0.0/16"]
  }
}

subnets = {
  subnet1 = {
    name                 = "frontend"
    resource_group_name  = "rg1"
    virtual_network_name = "vnet1"
    address_prefixes     = ["10.0.1.0/24"]
  }
  subnet2 = {
    name                 = "backend"
    resource_group_name  = "rg1"
    virtual_network_name = "vnet1"
    address_prefixes     = ["10.0.2.0/24"]
  }
}