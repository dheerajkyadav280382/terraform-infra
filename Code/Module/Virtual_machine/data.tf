data "azurerm_network_interface" "nicb1" {
    for_each = var.vmb18g92001

  name                = each.value.nic_name
#   location            = each.value.vm_location
  resource_group_name = each.value.rg_name
}