resource "azurerm_virtual_network" "ventblock" {
for_each=var.vnetname
  name                = each.value.name
  location            = each.value.location
  resource_group_name = each.value.resource_group_name
  address_space       = each.value.address_space
 

}