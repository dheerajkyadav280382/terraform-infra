resource "azurerm_subnet" "esbnet001" {
  for_each             = var.sbnt_1
  name                 = each.value.sbn_name
  resource_group_name  = each.value.rg_name
  virtual_network_name = each.value.vn_name
  address_prefixes     = each.value.address_prefixes

  # delegation {
  #   name = each.value.del_name

  #   service_delegation {
  #     name    = each.value.sd_name
  #     actions = each.value.sd_action
  #   }
  # }
}
