variable "rg_v_1" {
    type = map(object({
      rg_name = string
      rg_location= string
      rg_mgby=optional(string)
      rg_tags=optional(map(string))

    }))
  
}