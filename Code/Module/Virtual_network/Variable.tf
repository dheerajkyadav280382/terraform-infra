variable "vn_v_1" {
  type = map(object({
    vn_name     = string
    vn_location = string
    rg_name     = string
    vn_add      = optional(list(string))
    vn_dns      = optional(list(string))
  }))

}
