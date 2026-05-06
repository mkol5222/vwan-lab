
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

```