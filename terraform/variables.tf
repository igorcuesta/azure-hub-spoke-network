# Variables: valores que se pueden cambiar sin tocar el resto del código.

variable "subscription_id" {
  description = "ID de la suscripción de Azure (se define en terraform.tfvars, que no se sube a GitHub)"
  type        = string
}

variable "location" {
  description = "Región de Azure donde se crea todo"
  type        = string
  default     = "spaincentral"
}

variable "project" {
  description = "Prefijo para nombrar los recursos"
  type        = string
  default     = "hubspoke"
}

variable "tags" {
  description = "Etiquetas comunes para identificar los recursos del proyecto"
  type        = map(string)
  default = {
    proyecto = "azure-hub-spoke-network"
    entorno  = "lab"
    gestion  = "terraform"
  }
}
