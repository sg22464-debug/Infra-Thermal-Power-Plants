module "resource_group" {
  source = "../../Module/azurerm_resource_group"
  rg     = var.prod_Rgs
}
module "virtual_network" {
  depends_on = [module.resource_group]
  source     = "../../Module/azurerm_virtual_network"
  vnet       = var.prod_Vnets
}
module "subnets" {
  depends_on = [module.virtual_network]
  source     = "../../Module/azurerm_subnet"
  subnet     = var.prod_Subnets
}
module "public_ip" {
  depends_on = [module.resource_group]
  source     = "../../Module/azurerm_PIP"
  public_ip  = var.prod_Pips
}
module "network_interface_card" {
  depends_on = [module.subnets]
  source     = "../../Module/azurerm_NIC"
  nic        = var.prod_Nics
}
module "virtual_machine" {
  depends_on = [module.network_interface_card]
  source     = "../../Module/azurerm_vm"
  vm         = var.prod_Vms
}

# module "network_security_group" {
#   depends_on = [ module.resource_group ]
#   source = "../../Module/Azure_NSG"
#   nsg = var.Nsg
# }