variable "resource_groups" {}
variable "virtual_networks" {}
variable "subnets" {}

module "resource_groups" {
  source          = "../../child_modules/azurerm_resource_group"
  resource_groups = var.resource_groups
}

module "virtual_networks" {
  depends_on       = [module.resource_groups]
  source           = "../../child_modules/azurerm_virtual_network"
  virtual_networks = var.virtual_networks
}

module "subnets" {
  depends_on = [module.virtual_networks]
  source     = "../../child_modules/azurerm_subnet"
  subnets    = var.subnets
}