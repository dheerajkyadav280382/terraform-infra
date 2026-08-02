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
