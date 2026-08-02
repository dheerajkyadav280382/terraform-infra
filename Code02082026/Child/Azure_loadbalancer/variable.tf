variable "lbname"{
    type = map(object({
        lb_name             = string
        rg_name             = string
        location            = string
        pubip_name          = string
    
    frontend_ip_configurations = map(object({
        name                 = string
        public_ip_address_id = string
    }))
}))
}
variable "lbrulename"{
    type = map(object({
        lb_rule_name         = string
        loadbalancer_id      = string
        protocol             = string
        frontend_port        = number
        backend_port         = number
        frontend_ip_config_name = string
    }))
}