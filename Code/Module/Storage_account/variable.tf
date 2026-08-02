variable "stg_v_1" {
    type = map(object({
  stgv_name                     = string
  rg_name                     = string
  stgv_location                 = string
  stgv_act             = string
  stgv_acc_rt = string
  stgv_tag = optional(map(string))
    
    }))

}