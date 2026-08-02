data "azurerm_subnet" "dtb_subnet" {
    for_each = var.nic18g92
  name                 = each.value.sbn_name
  virtual_network_name = each.value.vn_name
  resource_group_name  = each.value.rg_name
}