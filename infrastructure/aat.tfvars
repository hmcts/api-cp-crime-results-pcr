api_mgmt_rg   = "rg-sps-platform-aat"
api_mgmt_name = "sps-api-mgmt-aat"

apim_product = {
  name                          = "cp-crime-results-pcr"
  subscription_required         = true
  subscriptions_limit           = 20
  approval_required             = false
  published                     = true
  product_access_control_groups = ["developers", "administrators", "guests"]
}

entra_tenant_id = "db827888-77df-4707-b3d9-24a3dfe32889"
entra_client_id = "2e323b9f-1d47-49b2-8774-2497e75d8293" # amp-api-pcr (stg)

apis = {
  pcrresults = {
    openapi_spec_path = "../src/main/resources/openapi/openapi-spec.yml"
    display_name      = "Crime Case Prison Court Register API (pcr)"
    path              = "amp/pcr"
    service_host      = "ccp-marketplace.prp.lv.cjscp"
    service_path      = "/pcr"
    revision          = "1"
  }
}

# Swap the consumer's stg token for a CP live token before calling prp, which trusts CP live tokens only.
token_exchange = {
  tenant_id = "77f54315-6dde-4fe7-9e17-74762c3eb096" # CP live (mpd), serves prp
  audience  = "fd94f972-0135-4930-80a5-f55fa7b11f29" # spn_amp_api_pcr_publisher (mpd)
  # "<external consumer client ID>" = "<backend-access app client ID>"
  client_map = {
    "e5b947ce-a761-4373-a437-2e21447d4808" = "ef4a0734-74dc-463f-80e0-a960cac8054b" # amp-test-external-client (stg) => amp-cpaccess-consumer-aat
  }
  # Live directory: never forward an unmapped consumer's stg token to prp; answer 403 instead.
  reject_unmapped = true
}
