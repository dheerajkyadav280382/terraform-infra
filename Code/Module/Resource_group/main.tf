resource "azurerm_resource_group" "b_rg_001" {
  for_each   = var.rg_v_1
  name       = each.value.rg_name
  location   = each.value.rg_location
  managed_by = each.value.rg_mgby
  tags       = each.value.rg_tags

}
