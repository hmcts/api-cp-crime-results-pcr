locals {
  product_id = {
    "sps-api-mgmt-sbox"    = "/subscriptions/bd2864ed-4f3e-45ed-9c6a-8d179674bab1/resourceGroups/rg-sps-platform-sbox/providers/Microsoft.ApiManagement/service/sps-api-mgmt-sbox/products/cp-crime-results-pcr"
    "sps-api-mgmt-demo"    = "/subscriptions/058bf954-ac1f-462b-bca4-42a30314bd74/resourceGroups/rg-sps-platform-demo/providers/Microsoft.ApiManagement/service/sps-api-mgmt-demo/products/cp-crime-results-pcr"
    "sps-api-mgmt-prod"    = "/subscriptions/890625e2-7a8b-445c-81b4-8044a062cef3/resourceGroups/rg-sps-platform-prod/providers/Microsoft.ApiManagement/service/sps-api-mgmt-prod/products/cp-crime-results-pcr"
    "sps-api-mgmt-preview" = "/subscriptions/7cfd7e05-06a1-4d9b-a426-db304bc99aab/resourceGroups/rg-sps-platform-preview/providers/Microsoft.ApiManagement/service/sps-api-mgmt-preview/products/cp-crime-results-pcr"
  }
}

# sbox only: the product and its groups were created by hand before this
# Terraform took them over. Import blocks for resources already in state are
# no-ops, so these stay harmless.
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
# first apply in each instance fails until that link is imported.
import {
  for_each = contains(keys(local.product_id), var.api_mgmt_name) ? toset(["administrators"]) : toset([])
  to       = module.product.azurerm_api_management_product_group.access_control_groups[each.key]
  id       = "${local.product_id[var.api_mgmt_name]}/groups/administrators"
}
