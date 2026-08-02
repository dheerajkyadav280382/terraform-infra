data "azurerm_subnet" "subnetblock" {
  for_each= var.nic_name
  name                 = each.value.subnet_name
  resource_group_name  = each.value.resource_group_name
  virtual_network_name = each.value.virtual_network_name
}
data "azurerm_public_ip" "public_ip" {
  for_each            = var.nic_name
  name                = each.value.pip_name
  location            = each.value.location
  resource_group_name = each.value.resource_group_name
}