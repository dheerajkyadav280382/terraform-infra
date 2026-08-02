module "resource_group" {
  source = "../Azure_resource_group"
  rgname = var.rgname
}

module "network_security_group" {
  depends_on = [module.resource_group]
  source     = "../uat/azurerm_nsg"
  nsg_v_1    = var.nsg_v_1
}

module "virtual_network" {
  depends_on = [module.resource_group]
  source     = "../uat/azurerm_virtual_network"
  vn_v_1     = var.vn_v_1
}

module "sub_network" {
  depends_on = [module.virtual_network]
  source     = "../uat/azurerm_subnet"
  sbnt_1     = var.sbnt_1
}

module "network_interface" {
  depends_on = [module.sub_network]
  source     = "../uat/azurerm_network_interface"
  nic18g92   = var.nic18g92
}

module "azurerm_virtual_machine" {
  depends_on = [module.network_interface]
  source     = "../uat/azure_virtual_machine"
  vmname     = var.vmname

}
module "virtual_network_peering" {
  depends_on = [module.virtual_network]
  source     = "../uat/azurerm_vnet_peering"
  vnpname    = var.vnpname
}

module "azure_bastion" {
  depends_on = [module.sub_network]
  source     = "../uat/azurerm_bastion_host"
  az_bastion = var.az_bastion
  pubip18g92 = var.pubip18g92
}
