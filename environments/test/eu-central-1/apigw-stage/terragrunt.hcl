include "root" {
  path = find_in_parent_folders("root.hcl")
  expose = true
}

dependency "apigw-rest-api"  { config_path = "${get_terragrunt_dir()}/../apigw-rest-api" }
dependency "route_orders"    { config_path = "${get_terragrunt_dir()}/../apigw-routes/orders" }
dependency "route_orders_id" { config_path = "${get_terragrunt_dir()}/../apigw-routes/orders-id" }

inputs = {
  rest_api_id = dependency.apigw-rest-api.outputs.rest_api_id
  stage_name  = include.root.locals.stage_name
  redeployment_hashes = [
    dependency.route_orders.outputs.redeployment_hash,
    dependency.route_orders_id.outputs.redeployment_hash,
  ]
}