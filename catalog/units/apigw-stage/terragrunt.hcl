include "root" {
  path = find_in_parent_folders("root.hcl")
}

terraform {
  source = "${dirname(find_in_parent_folders("root.hcl"))}/catalog/modules/apigw-stage"
}

inputs = {
  stage_name          = values.stage_name
  rest_api_id         = values.rest_api_id
  redeployment_hashes = values.redeployment_hashes
}