api_mgmt_rg   = "rg-sps-platform-prod"
api_mgmt_name = "sps-api-mgmt-prod"

apim_product = {
  name                          = "cp-crime-results-pcr"
  subscription_required         = true
  subscriptions_limit           = 20
  approval_required             = false
  published                     = true
  product_access_control_groups = ["developers", "administrators", "guests"]
}

entra_tenant_id = "0d0315f6-3c04-4edb-ac37-b05f580cc122"
entra_client_id = "be3135ea-fa8d-4087-9976-52a00e9c5fca" # amp-api-pcr (prod)

apis = {
  pcrresults = {
    openapi_spec_path = "../src/main/resources/openapi/openapi-spec.yml"
    display_name      = "Crime Case Prison Court Register API (pcr)"
    path              = "amp/pcr"
    service_host      = "ccp-marketplace.prd.lv.cjscp"
    service_path      = "/pcr"
    revision          = "1"
  }
}

# Swap the consumer's prod token for a CP live token before calling prd, which trusts CP live tokens only.
token_exchange = {
  tenant_id = "77f54315-6dde-4fe7-9e17-74762c3eb096" # CP live (mpd), serves prd
  audience  = "fd94f972-0135-4930-80a5-f55fa7b11f29" # spn_amp_api_pcr_publisher (mpd)
  clients = {
    amp-test-external-client = {
      amp_client_id_ext_entra = "d932c612-2739-4852-911d-d02bec443e2a" # prod
      amp_client_id_cnp_entra = "c646f422-3667-4e7b-b21d-093a6c73c207"
      cp_access_app_name      = "amp-cpaccess-consumer-prod"
    }
  }
  # No per-client subscriptions here yet. Add consumers and subscription_key_vault_name, give clients
  # their keys, then remove this line.
  require_own_key = false
  # Live directory: never forward an unmapped consumer's prod token to prd; answer 403 instead.
  reject_unmapped = true
}
