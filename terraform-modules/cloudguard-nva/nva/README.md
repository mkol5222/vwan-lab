# Check Point CloudGuard Virtual WAN Module
This Terraform module deploys Check Point CloudGuard Network Security Virtual WAN NVA solution in Azure.
As part of the deployment the following resources are created:
- Resource groups
- Virtual WAN
- Virtual WAN Hub
- Azure Managed Application:
  - NVA
  - Managed identity

For additional information,
please see the [CloudGuard Network for Azure Virtual WAN Deployment Guide](https://sc1.checkpoint.com/documents/IaaS/WebAdminGuides/EN/CP_CloudGuard_Network_for_Azure_vWAN/Default.htm)

## Usage
Follow best practices for using CGNS modules on [the root page](https://registry.terraform.io/modules/CheckPointSW/cloudguard-network-security/azure/latest).
