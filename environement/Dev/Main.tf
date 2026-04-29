module "resource_group" {
  source = "../../Module/Resource_group"
  rg_v_1 = var.rg_v_1
}

# module "storage_account" {
#   depends_on = [module.resource_group]
#   source     = "../../Module/Storage_account"
#   stg_v_1    = var.stg_v_1
# }

module "network_security_group" {
  depends_on = [module.resource_group]
  source     = "../../Module/Network_security_group"
  nsg_v_1    = var.nsg_v_1
}

module "virtual_network" {
  depends_on = [module.resource_group]
  source     = "../../Module/Virtual_network"
  vn_v_1     = var.vn_v_1
}

module "sub_network" {
  depends_on = [module.virtual_network]
  source     = "../../Module/Subnet"
  sbnt_1     = var.sbnt_1
}

module "network_interface" {
  depends_on = [module.sub_network]
  source     = "../../Module/network_interface"
  nic18g92   = var.nic18g92
}

module "azurerm_virtual_machine" {
  depends_on  = [module.network_interface]
  source      = "../../Module/Virtual_machine"
  vmb18g92001 = var.vmb18g92001

}
