# ---------------------------------------------------------------------------
# Grupo de recursos: una "carpeta" lógica en Azure que agrupa todo el proyecto.
# Al borrarla se borra todo lo que contiene. Coste: gratis.
# ---------------------------------------------------------------------------
resource "azurerm_resource_group" "rg" {
  name     = "rg-${var.project}-lab"
  location = var.location
  tags     = var.tags
}

# ---------------------------------------------------------------------------
# VNet HUB: la red central. Equivale a un rango de direccionamiento privado
# (como diseñar el direccionamiento de una sede). Coste: gratis.
# ---------------------------------------------------------------------------
resource "azurerm_virtual_network" "hub" {
  name                = "vnet-hub"
  location            = azurerm_resource_group.rg.location
  resource_group_name = azurerm_resource_group.rg.name
  address_space       = ["10.0.0.0/16"]
  tags                = var.tags
}

# Subred para el router/firewall virtual (NVA) que veremos en la fase 3.
resource "azurerm_subnet" "hub_nva" {
  name                 = "snet-nva"
  resource_group_name  = azurerm_resource_group.rg.name
  virtual_network_name = azurerm_virtual_network.hub.name
  address_prefixes     = ["10.0.1.0/24"]
}

# Subred de gestión (jump host / bastión).
resource "azurerm_subnet" "hub_mgmt" {
  name                 = "snet-mgmt"
  resource_group_name  = azurerm_resource_group.rg.name
  virtual_network_name = azurerm_virtual_network.hub.name
  address_prefixes     = ["10.0.2.0/24"]
}
