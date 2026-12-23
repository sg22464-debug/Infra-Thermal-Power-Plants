data "azurerm_subnet" "subnets" {
  for_each = var.nic
  name                 = each.value.subnets_name
  resource_group_name  = each.value.resource_group_name
  virtual_network_name = each.value.virtual_network_name
}
data "azurerm_public_ip" "PIP" {
  for_each = var.nic
    name                = each.value.pip_name
  resource_group_name = each.value.resource_group_name
}
# data "azurerm_network_security_group" "nsg" {
#    for_each = var.nic
#   name                = each.value.nsg_name
#   resource_group_name = each.value.resource_group_name
# }