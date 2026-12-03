variable "azure_region" {
  description = "Región de Azure donde se desplegarán los recursos (Este de EE. UU.)."
  type        = string
  default     = "eastus"
}

variable "tamano_vm" {
  description = "Tamaño de la Máquina Virtual Linux (económico / capa gratuita)."
  type        = string
  default     = "Standard_B1s"
}
