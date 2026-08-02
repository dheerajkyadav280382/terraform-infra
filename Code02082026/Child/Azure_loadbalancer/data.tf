data "azurerm_public_ip" "pubipblock" {
  for_each            = var.lbname
  name                = each.value.pubip_name
  location            = each.value.location
  resource_group_name = each.value.rg_name
  # allocation_method   = "Static"
  # sku                 = "Standard"
}
