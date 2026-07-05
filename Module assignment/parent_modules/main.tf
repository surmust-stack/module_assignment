module "resource_group" {
  source          = "../child_modules/azurerm_resource_group"
  resource_groups = var.resource_groups
}

module "virtual_network" {
  depends_on       = [module.resource_group]
  source           = "../child_modules/azurerm_virtual_network"
  virtual_networks = var.virtual_networks
}

module "subnet" {
  depends_on = [module.virtual_network]
  source     = "../child_modules/azurerm_subnet"
  subnets    = var.subnets
}

# module "virtual_machine" {
#  # depends_on      = [module.subnet]
#   source          = "../child_modules/azurerm_virtual_machine"
#   #virtual_machines = var.virtual_machines
# }