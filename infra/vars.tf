variable "subscription_id" {
  default = "61df983c-f09b-4f84-9517-c840bb51fe29"
}
variable "tenant_id" {
  default = "d8834ae8-5b22-4f60-b45a-226c603e0c64"
}


variable "location" {
  default = "centralindia"
}

variable "rg_name" {
  default = "devops-aks-rg"
}

variable "vnet_name" {
  default = "devops-vnet"
}

variable "vnet_address_space" {
  default = ["10.0.0.0/16"]
}

variable "aks_subnet_name" {
  default = "aks-subnet"
}

variable "aks_subnet_prefix" {
  default = ["10.0.1.0/24"]
}

# variable "acr_id" {
#   type = string
# }

variable "acr_name" {
  default = "vishal3112"
}

variable "aks_name" {
  default = "devops-aks"
}

variable "node_vm_size" {
  default = "Standard_D2s_v3"
}

variable "node_count" {
  default = 1
}