variable "sbnt_1" {
  type = map(object({
  sbn_name  = string
  rg_name  = string
  vn_name = string
  address_prefixes     = optional(list(string))
  # del_name=optional(string)
  # sd_name=optional(string)
  # sd_action=optional(list(string))

  }))
}