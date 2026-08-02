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
