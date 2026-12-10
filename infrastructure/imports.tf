locals {
  # Add an APIM instance here only after its first apply has created the product.
  # Importing earlier fails the plan: the object to import doesn't exist yet.
  product_id = {
    "sps-api-mgmt-sbox"    = "/subscriptions/bd2864ed-4f3e-45ed-9c6a-8d179674bab1/resourceGroups/rg-sps-platform-sbox/providers/Microsoft.ApiManagement/service/sps-api-mgmt-sbox/products/cp-crime-results-pcr"
    "sps-api-mgmt-preview" = "/subscriptions/7cfd7e05-06a1-4d9b-a426-db304bc99aab/resourceGroups/rg-sps-platform-preview/providers/Microsoft.ApiManagement/service/sps-api-mgmt-preview/products/cp-crime-results-pcr"
    "sps-api-mgmt-demo"    = "/subscriptions/058bf954-ac1f-462b-bca4-42a30314bd74/resourceGroups/rg-sps-platform-demo/providers/Microsoft.ApiManagement/service/sps-api-mgmt-demo/products/cp-crime-results-pcr"
    "sps-api-mgmt-aat"     = "/subscriptions/70bea6e3-384f-4cf4-b551-743a78d716cd/resourceGroups/rg-sps-platform-aat/providers/Microsoft.ApiManagement/service/sps-api-mgmt-aat/products/cp-crime-results-pcr"
  }
}

# sbox: the product and its groups were created by hand before this Terraform
# took them over. They're already in state, so these are no-ops there.
import {
  for_each = var.api_mgmt_name == "sps-api-mgmt-sbox" ? toset(["sbox"]) : toset([])
  to       = module.product.azurerm_api_management_product.product
  id       = local.product_id[var.api_mgmt_name]
}

import {
  for_each = var.api_mgmt_name == "sps-api-mgmt-sbox" ? toset(["developers", "guests"]) : toset([])
  to       = module.product.azurerm_api_management_product_group.access_control_groups[each.key]
  id       = "${local.product_id[var.api_mgmt_name]}/groups/${each.key}"
}

# APIM auto-attaches the administrators group to every new product, so the
# first apply in each instance fails with "already exists" until that link is
# imported. Hence the follow-up entry in product_id after that first apply.
import {
  for_each = contains(keys(local.product_id), var.api_mgmt_name) ? toset(["administrators"]) : toset([])
  to       = module.product.azurerm_api_management_product_group.access_control_groups[each.key]
  id       = "${local.product_id[var.api_mgmt_name]}/groups/administrators"
}
