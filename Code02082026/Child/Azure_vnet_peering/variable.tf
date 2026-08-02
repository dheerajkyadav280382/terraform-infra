variable "peername" {
  type = map(object({
    peer_name            = string
    resource_group_name  = string
    virtual_network_name = string
    remote_vname         = string
    remote_rg_name       = string
  }))

}
