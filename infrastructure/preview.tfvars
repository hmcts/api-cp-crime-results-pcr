api_mgmt_rg   = "rg-sps-platform-preview"
api_mgmt_name = "sps-api-mgmt-preview"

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
    service_host      = "ccp-marketplace.sit.nl.cjscp"
    service_path      = "/pcr"
    revision          = "1"
  }
}

# Swap the consumer's stg token for a CP token before calling SIT.
token_exchange = {
  tenant_id = "e2995d11-9947-4e78-9de6-d44e0603518e" # CP nonlive (mdv), serves SIT
  audience  = "d03af961-b3a6-4b59-ba5e-ad16a6329b6b" # spn_amp_api_pcr_publisher (mdv)
  clients = {
    amp-test-external-client = {
      amp_client_id_ext_entra = "e5b947ce-a761-4373-a437-2e21447d4808" # stg
      amp_client_id_cnp_entra = "7b4c0825-444b-42fd-a2a1-08316b566194"
      cp_access_app_name      = "amp-cpaccess-consumer-preview"
    }
  }
  # No per-client subscriptions here yet. Add consumers and subscription_key_vault_name, give clients
  # their keys, then remove this line.
  require_own_key = false
}
