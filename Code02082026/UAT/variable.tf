#ressouce group vairable
variable "rgname" {
  type = map(object({
    name     = string
    location = string
  }))
 }
#virtual Network variable
variable "vnetname" {
  type = map(object({
    name                = string
    location            = string
    resource_group_name = string
    address_space       = list(string)
  }))
}
#subnet variable
variable "subnetname" {
  type = map(object({
    name                 = string
    resource_group_name  = string
    virtual_network_name = string
    address_prefixes     = list(string)
  }))
}
#nsg variable
variable "nsgname" {
  type = map(object({
    name                = string
    resource_group_name = string
    location            = string
  }))
}
#public ip variable
variable "pubip_name" { 
  type = map(object({
    pubip_name          = string
    location            = string
    resource_group_name = string
  }))
}
#nic variable
variable "nic_name" {
  type = map(object({
    nic_name                     = string
    location                     = string
    resource_group_name          = string
    ip_name                      = string
    subnet_name                  = string
    private_ip_address_allocation= string
    pip_name                     = string
  }))
}
#vnet peering variable
variable "peername" {
  type = map(object({
    peer_name            = string
    resource_group_name  = string
    virtual_network_name = string
    remote_vname         = string
    remote_rg_name       = string
  }))
}
#load balancer variable
variable "lbname" {
  type = map(object({
    lb_name             = string
    rg_name             = string
    location            = string
    pubip_name          = string
    
    frontend_ip_configurations = map(object({
        name                 = string
        public_ip_address_id = string
    }))
  }))
}   #load balancer rule variable
variable "lbrulename" {
  type = map(object({
    lb_rule_name         = string
    loadbalancer_id      = string
    protocol             = string
    frontend_port        = number
    backend_port         = number
    frontend_ip_config_name = string
  }))
}
#azure Bastion variable
variable "az_bastion" {
  type = map(object({
    bastion_name = string
    rg_name      = string
    location     = string
    ip_config_name = string
    sbn_name = string
    vn_name = string
    puip_name = string
  }))
}
#virtual machine variable
variable "vmname" {
  type = map(object({
    vm-name             = string
    resource_group_name = string
    location            = string
    vm-size             = string
    nic_name            = string
    storage_image_references = map(object({

      publisher = string
      offer     = string
      sku       = string
      version   = string
    }))

    storage_os_disks = map(object({

      name              = string
      caching           = string
      create_option     = string
      managed_disk_type = string

    }))


    os_profiles = map(object({
      computer_name  = string
      admin_username = string
      admin_password = string
    }))

    os_profile_linux_configs = optional(map(object({
      disable_password_authentication = bool
    })),{})

    os_profile_windows_configs = optional(map(object({
      provision_vm_agent        = bool
      enable_automatic_upgrades = bool
    })),{})

  }))
}
