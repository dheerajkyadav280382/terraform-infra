variable "nic18g92" {
  type = map(object({
    nic_name = string
    location = string
    rg_name  = string
    sbn_name = string
    vn_name  = string
    ip_configurations = map(object({
      ip_name                       = string
      private_ip_address_allocation = string
    }))


  }))

}
