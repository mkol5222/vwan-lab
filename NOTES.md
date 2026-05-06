
image version 8200.900777.2027
-> 8200.900777.1869

```
data "http" "image_versions" {
  method = "GET"
  url    = "https://management.azure.com/subscriptions/${var.subscription_id}/providers/Microsoft.Network/networkVirtualApplianceSKUs/checkpoint${local.license_types[var.license_type]}?api-version=2020-05-01"
  request_headers = {
    Accept          = "application/json"
    "Authorization" = "Bearer ${local.access_token}"
  }
}
```

```shell
cd /workspaces/vwan-lab/vwan; cat terraform.tfstate |jq -c -r '.resources[]|.instances[] | .attributes| select(.url== "https://management.azure.com/subscriptions/f4ad5e85-ec75-4321-8854-ed7eb611f61d/providers/Microsoft.Network/networkVirtualApplianceSKUs/checkpoint?api-version=2020-05-01") | .response_body' | jq -r '.properties.availableVersions[]' | grep ^82 | sort 

# find NVA public IPs
az network virtual-appliance list

az network virtual-appliance list | jq -r '.[]|select(.name=="vwan-lab-tf-vwan-nva")|.virtualApplianceNics'

# SSH
ssh -i ~/.ssh/ida_rsa.pub admin@20.107.173.182

###
[Expert@vwan-lab-tf-vwan-nva000001:0]# cat bootstrap.txt 
# Wed May  6 05:09:19 EDT 2026: hello_world

[Expert@vwan-lab-tf-vwan-nva000001:0]# cat /etc/in-azure 
# jaguar_opt_main-777-991002027-GW.raw
```

```
Terraform will perform the following actions:

  # module.vwan.azapi_resource.managed_app will be updated in-place
  ~ resource "azapi_resource" "managed_app" {
      ~ body                      = {
          ~ properties = {
              ~ parameters             = {
                  ~ imageVersion                = {
                      ~ value = "8200.900777.2027" -> "8200.900777.1869"
                    }
                    tags                        = {
                        value = {
                            "Microsoft.Network/networkVirtualAppliances" = {}
                        }
                    }
                    # (26 unchanged attributes hidden)
                }
                # (1 unchanged attribute hidden)
            }
            # (3 unchanged attributes hidden)
        }
```

```bash
# NVA was replaced - fingerprint changed
ssh-keygen -f "/home/vscode/.ssh/known_hosts" -R "20.107.173.182"
ssh -i ~/.ssh/ida_rsa.pub admin@20.107.173.182

[Expert@vwan-lab-tf-vwan-nva000001:0]# cat /etc/in-azure 
# jaguar_opt_main-777-991001869-GW.raw