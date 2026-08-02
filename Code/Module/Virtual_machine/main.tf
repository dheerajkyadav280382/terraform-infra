resource "azurerm_virtual_machine" "vm001" {
  for_each              = var.vmb18g92001
  name                  = each.value.vm_name
  location              = each.value.vm_location
  resource_group_name   = each.value.rg_name
  network_interface_ids = [data.azurerm_network_interface.nicb1[each.key].id]
  vm_size               = each.value.vm_size


  dynamic "storage_image_reference" {
    for_each = each.value.storage_image_references
    content {
      publisher = storage_image_reference.value.publisher
      offer     = storage_image_reference.value.offer
      sku       = storage_image_reference.value.sku
      version   = storage_image_reference.value.version
    }

  }
  dynamic "storage_os_disk" {
    for_each = each.value.storage_os_disks
    content {
      name              = storage_os_disk.value.s_name
      caching           = storage_os_disk.value.caching
      create_option     = storage_os_disk.value.create_option
      managed_disk_type = storage_os_disk.value.managed_disk_type
    }

  }
  dynamic "os_profile" {
    for_each = each.value.os_profiles
    content {
      computer_name  = os_profile.value.computer_name
      admin_username = os_profile.value.admin_username
      admin_password = os_profile.value.admin_password
    }

  }
  dynamic "os_profile_linux_config" {
    for_each = each.value.os_profile_linux_configs
    content {
      disable_password_authentication = os_profile_linux_config.value.disable_password_authentication
    }

  }
}

