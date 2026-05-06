provider "azurerm" {
  features {}
}

module "vwan" {
  source = "git::https://github.com/mkol5222/fork-of-terraform-azure-cloudguard-network-security.git//modules/nva?ref=main"

  # Authentication Variables
  authentication_method = "Service Principal"
  client_secret         = var.password
  client_id             = var.appId
  tenant_id             = var.tenant
  subscription_id       = var.subscriptionId

  # Basic Configurations Variables
  resource_group_name = "vwan-lab-tf-managed-app-resource-group"
  location            = "northeurope"
  tags                = {}

  # Virtual WAN Configurations Variables
  vwan_name               = "vwan-lab-tf-vwan"
  vwan_hub_name           = "vwan-lab-tf-vwan-hub"
  vwan_hub_address_prefix = "10.0.0.0/16"

  # Network Virtual Appliance Configurations Variables
  managed_app_name                = "vwan-lab-tf-vwan-managed-app-nva"
  nva_rg_name                     = "vwan-lab-tf-vwan-nva-rg"
  nva_name                        = "vwan-lab-tf-vwan-nva"
  os_version                      = "R82"
  license_type                    = "Security Enforcement (NGTP)"
  scale_unit                      = "2"
  bootstrap_script                = "touch /home/admin/bootstrap.txt; echo \"$(date): hello_world\" > /home/admin/bootstrap.txt"
  admin_shell                     = "/etc/cli.sh"
  sic_key                         = "xxxxxxxxxxxx"
  admin_SSH_key                   = var.ssh_key
  maintenance_mode_password_hash  = ""
  serial_console_password_hash    = ""
  bgp_asn                         = "64512"
  custom_metrics                  = "yes"
  routing_intent_internet_traffic = "yes"
  routing_intent_private_traffic  = "yes"
  existing_public_ip              = ""
  new_public_ip                   = "yes"

  # Smart-1 Cloud Configurations Variables
  smart1_cloud_token_a = ""
  smart1_cloud_token_b = ""
  smart1_cloud_token_c = ""
  smart1_cloud_token_d = ""
  smart1_cloud_token_e = ""
}