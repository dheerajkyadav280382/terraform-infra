data "azurerm_network_interface" "dbnicblock" {
  for_each = var.vmname

  name                = each.value.nic_name
  resource_group_name = each.value.resource_group_name
}
