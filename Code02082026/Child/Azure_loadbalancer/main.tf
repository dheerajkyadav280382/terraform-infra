resource "azurerm_lb" "lb_block" {
  for_each            = var.lbname
  name                = each.value.lb_name
  location            = each.value.location
  resource_group_name = each.value.rg_name

  dynamic "frontend_ip_configuration" {
    for_each=each.value.frontend_ip_configurations
    content {
      name                 = frontend_ip_configuration.value.name
      public_ip_address_id = data.azurerm_public_ip.pubipblock[each.key].id
    }
  }
}

resource "azurerm_lb_rule" "lbreule_block" {
  for_each                       = var.lbrulename
  loadbalancer_id                = azurerm_lb.lb_block[each.value.loadbalancer_id].id
  name                           = each.value.lbrulename.lb_rule_name
  protocol                       = each.value.protocol
  frontend_port                  = each.value.frontend_port
  backend_port                   = each.value.backend_port
  frontend_ip_configuration_name = each.value.frontend_ip_config_name
}
