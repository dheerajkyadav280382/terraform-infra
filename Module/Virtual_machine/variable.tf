variable "vmb18g92001" {
  type = map(object({
    vm_name     = string
    vm_location = string
    rg_name     = string
    nic_name    = string
    vm_size     = string

storage_image_references=map(object({
    publisher = string
    offer     = string
    sku       = string
    version   = string

}))
   
storage_os_disks=map(object({
   s_name            = string
    caching           = string
    create_option     = string
    managed_disk_type = string

}))
    

os_profiles=map(object({
   computer_name  = string
    admin_username = string
    admin_password = string

}))

    
os_profile_linux_configs=map(object({
   disable_password_authentication = bool

}))
    


  }))

}
