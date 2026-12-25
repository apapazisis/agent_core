include "root" {
  path = find_in_parent_folders("root.hcl")
  expose = true
}

dependency "apigw-rest-api"  { config_path = "${get_terragrunt_dir()}/../apigw-rest-api" }

dependency "route_orders"    { 
  config_path = "${get_terragrunt_dir()}/../apigw-routes/orders" 

  mock_outputs = {
    redeployment_hash = "mocked_redeployment_hash"
  }
  mock_outputs_allowed_terraform_commands = ["init", "validate", "plan"]  
}

dependency "route_orders_id" { 
  config_path = "${get_terragrunt_dir()}/../apigw-routes/orders-id" 

  mock_outputs = {
    redeployment_hash = "mocked_redeployment_hash"
  }
  mock_outputs_allowed_terraform_commands = ["init", "validate", "plan"]
}

include "apigw-stage" {
  path = "${dirname(find_in_parent_folders("root.hcl"))}/_envcommon/apigw-stage.hcl"
}

inputs = {
  rest_api_id = dependency.apigw-rest-api.outputs.rest_api_id
  stage_name  = include.root.locals.stage_name
  redeployment_hashes = [
    dependency.route_orders.outputs.redeployment_hash,
    dependency.route_orders_id.outputs.redeployment_hash,
  ]
}