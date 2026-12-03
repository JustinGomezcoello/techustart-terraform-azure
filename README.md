# TechUStart - Despliegue Automatizado de VM Linux con Apache en Azure (Terraform)

Infraestructura como Código (IaC) con Terraform para aprovisionar de forma segura y reproducible un servidor web Linux en Microsoft Azure para la empresa **TechUStart**.

## Estructura del Proyecto

- `variables.tf`: Define `azure_region` (`eastus` por defecto) y `tamano_vm` (`Standard_B1s` por defecto).
- `main.tf`: Contiene los bloques ordenados requeridos:
  1. Bloque `terraform` con version pinning (`~> 3.0` para `azurerm`).
  2. Proveedor `azurerm` con `features {}`.
  3. Grupo de recursos (`azurerm_resource_group`).
  4. Red virtual (`azurerm_virtual_network`), subred (`azurerm_subnet`) e IP pública (`azurerm_public_ip`).
  5. Grupo de seguridad de red (`azurerm_network_security_group`) con regla entrante únicamente para el puerto `80` (HTTP) y su asociación a la NIC.
  6. Interfaz de red (`azurerm_network_interface`).
  7. Máquina virtual Linux Ubuntu 22.04 LTS (`azurerm_linux_virtual_machine`) con credenciales SSH básicas y `custom_data` codificado en Base64 para instalar y levantar Apache (`apache2`).
  8. `output` con la dirección IP pública asignada a la VM.

## Requisitos Previos

- [Terraform](https://developer.hashicorp.com/terraform/install) >= 1.5.0
- [Azure CLI](https://learn.microsoft.com/en-us/cli/azure/install-azure-cli) (`az login`)
- Llave SSH pública RSA en `~/.ssh/id_rsa.pub` (generable con `ssh-keygen -t rsa -b 4096`).

## Uso

```bash
# 1. Iniciar sesión en Azure
az login

# 2. Inicializar Terraform y descargar el proveedor azurerm
terraform init

# 3. Validar la sintaxis y configuración
terraform validate

# 4. Previsualizar los recursos a crear
terraform plan

# 5. Desplegar la infraestructura
terraform apply

# 6. Destruir los recursos al finalizar para evitar costos en Pay-As-You-Go
terraform destroy
```
