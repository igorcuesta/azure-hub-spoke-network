# Qué versión de Terraform y qué "proveedor" usamos.
# Un proveedor es el plugin que sabe hablar con una nube concreta (aquí, Azure).
terraform {
  required_version = ">= 1.6"

  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 4.0"
    }
  }
}

provider "azurerm" {
  features {}
  subscription_id = var.subscription_id
}
