resource "azurerm_storage_account" "b_stg_001" {
  for_each = var.stg_v_1
  name                     = each.value.stgv_name
  resource_group_name      = each.value.rg_name
  location                 = each.value.stgv_location
  account_tier             = each.value.stgv_act
  account_replication_type = each.value.stgv_acc_rt
  tags                     = each.value.stgv_tag
  
}