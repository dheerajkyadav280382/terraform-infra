data "azurerm_virtual_network" "remote_vnet" {
  for_each            = var.peername
  name                = each.value.remote_vname
  resource_group_name = each.value.remote_rg_name
}
