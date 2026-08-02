resource "azurerm_public_ip" "pubip_block" {
    for_each = var.pubip_name
  name                    = each.value.pubip_name
  location                = each.value.location
  resource_group_name     = each.value.resource_group_name
  allocation_method       = "Dynamic"
  idle_timeout_in_minutes = 30

}