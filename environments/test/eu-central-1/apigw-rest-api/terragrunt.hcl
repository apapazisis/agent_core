include "root" {
  path = find_in_parent_folders("root.hcl")
}

include "apigw-rest-api" {
  path = "${dirname(find_in_parent_folders("root.hcl"))}/_envcommon/apigw-rest-api.hcl"
}

inputs = {
  name = "shopsmart-api"
  description = "ShopSmart orders API"
  stage_name = "test"
}