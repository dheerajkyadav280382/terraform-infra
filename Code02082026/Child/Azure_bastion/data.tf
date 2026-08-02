data "azurerm_subnet" "bastion_subnet" {
  for_each             = var.az_bastion
  name                 = each.value.sbn_name
  virtual_network_name = each.value.vn_name
  resource_group_name  = each.value.rg_name
}

data "azurerm_public_ip" "bastion_public_ip" {
  for_each = var.az_bastion
  name     = each.value.puip_name
  # location            = each.value.location
  resource_group_name = each.value.rg_name
}
