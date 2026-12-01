# Outputs: datos que Terraform muestra al terminar (útiles para comprobar).

output "resource_group" {
  value = azurerm_resource_group.rg.name
}

output "hub_vnet" {
  value = {
    name          = azurerm_virtual_network.hub.name
    address_space = azurerm_virtual_network.hub.address_space
  }
}

output "hub_subnets" {
  value = {
    (azurerm_subnet.hub_nva.name)  = azurerm_subnet.hub_nva.address_prefixes[0]
    (azurerm_subnet.hub_mgmt.name) = azurerm_subnet.hub_mgmt.address_prefixes[0]
  }
}
