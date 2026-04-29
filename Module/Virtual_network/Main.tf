resource "azurerm_virtual_network" "VN001" {
  for_each            = var.vn_v_1
  name                = each.value.vn_name
  location            = each.value.vn_location
  resource_group_name = each.value.rg_name
  address_space       = each.value.vn_add
  dns_servers         = each.value.vn_dns

}

