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

# CP prp trusts CP live tokens only, so aat needs APIM token exchange to CP live (mpd). Off until
# sps-api-mgmt-aat has the token-exchange identity and fragment, an amp-cpaccess-consumer-aat app and
# its grant on spn_amp_api_pcr_publisher (mpd); APIM rejects a policy that names a missing fragment.
token_exchange = null
