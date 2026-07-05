resource_groups = {
  rg-dev = {
    name     = "rg-dev"
    location = "Australia East"
  }
}

virtual_networks = {
  vnet-dev = {
    name                = "vnet-dev"
    location            = "Australia East"
    resource_group_name = "rg-dev"
    address_space       = ["10.0.0.0/16"]
  }
}

subnets = {
  subnet-dev = {
    name                 = "frontend_subnet-dev"
    resource_group_name  = "rg-dev"
    virtual_network_name = "vnet-dev"
    address_prefixes     = ["10.0.1.0/24"]
  }
  subnet-dev2 = {
    name                 = "backend_subnet-dev"
    resource_group_name  = "rg-dev"
    virtual_network_name = "vnet-dev"
    address_prefixes     = ["10.0.2.0/24"]
  }
}