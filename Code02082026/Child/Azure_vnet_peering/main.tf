resource "azurerm_virtual_network_peering" "vnpeer1" {
  for_each                  = var.peername
  name                      = each.value.peer_name
  resource_group_name       = each.value.resource_group_name
  virtual_network_name      = each.value.virtual_network_name
  remote_virtual_network_id = data.azurerm_virtual_network.remote_vnet[each.key].id
}

# resource "azurerm_virtual_network_peering" "vnpeer2" {
#   name                      = "linux-windows"
#   resource_group_name       = azurerm_resource_group.example.name
#   virtual_network_name      = azurerm_virtual_network.example-2.name
#   remote_virtual_network_id = azurerm_virtual_network.example-1.id
# }
