# SP

#   client_secret         = var.client_secret
#   client_id             = var.client_id
#   tenant_id             = var.tenant_id
#   subscription_id       = var.subscription_id

#
# TF_VAR_subscriptionId=
# TF_VAR_tenant=
# TF_VAR_appId=
# TF_VAR_password=
# TF_VAR_displayName=


variable "password" {
  description = "The client secret for the Azure Service Principal."
  type        = string
  sensitive   = true
}

variable "appId" {
  description = "The client ID for the Azure Service Principal."
  type        = string
}

variable "tenant" {
  description = "The tenant ID for the Azure Service Principal."
  type        = string
}

variable "subscriptionId" {
  description = "The subscription ID for the Azure Service Principal."
  type        = string
}

# SSH key
variable "ssh_key" {
  description = "The SSH key for accessing the Azure resources."
  type        = string
  sensitive   = true
}