rg_v_1 = {
  rg1 = {
    rg_name     = "tim"
    rg_location = "West Europe"
  }
}
# stg_v_1 = {
#   stg1 = {
#     stgv_name     = "timstg"
#     rg_name       = "tim"
#     stgv_location = "eastus"
#     stgv_act      = "Standard"
#     stgv_acc_rt   = "LRS"
#   }
# }
nsg_v_1 = {
  nsg1 = {
    nsg_name = "timnsg"
    nsg_loc  = "West Europe"
    rg_name  = "tim"
    security_rules = {
      rule_1 = {
        sr_name                    = "tt123"
        priority                   = 100
        direction                  = "Inbound"
        access                     = "Allow"
        protocol                   = "Tcp"
        source_port_range          = "*"
        destination_port_range     = "*"
        source_address_prefix      = "*"
        destination_address_prefix = "*"
      }

    }

  }
}

vn_v_1 = {
  vn_001 = {
    vn_name     = "VN_demor01"
    vn_location = "West Europe"
    rg_name     = "tim"
    vn_add      = ["10.0.0.0/16"]

  }
}

sbnt_1 = {
  sbnt_001 = {
    sbn_name         = "sbnet1"
    rg_name          = "tim"
    vn_name          = "VN_demor01"
    address_prefixes = ["10.0.1.0/24"]

  }

}

nic18g92 = {
  nic18g92_1 = {
    nic_name = "nicg92001"
    location = "West Europe"
    rg_name  = "tim"
    sbn_name = "sbnet1"
    vn_name  = "VN_demor01"

    ip_configurations = {
      ip_cofig01 = {
        ip_name = "ftnicip001"

        private_ip_address_allocation = "Dynamic"
    } }


  }

}




vmb18g92001 = {
  vm_001 = {
    vm_name     = "first_vm"
    vm_location = "West Europe"
    rg_name     = "tim"
    nic_name    = "nicg92001"
    vm_size     = "Standard_DS1_v2"

    storage_image_references = {
      stimage1 = {

        publisher = "Canonical"
        offer     = "0001-com-ubuntu-server-jammy"
        sku       = "22_04-lts"
        version   = "latest"
      }
    }

    storage_os_disks = {
      stgondisk1 = {
        s_name            = "myosdisk1"
        caching           = "ReadWrite"
        create_option     = "FromImage"
        managed_disk_type = "Standard_LRS"
      }
    }

    os_profiles = {
      osprifile1 = {
        computer_name  = "hostname"
        admin_username = "testadmin"
        admin_password = "Password1234!"
      }
    }
    os_profile_linux_configs = {
      ospl1 = {

        disable_password_authentication = false

      }
    }

  }
}
