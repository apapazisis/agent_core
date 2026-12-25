terraform {
  source = "${dirname(find_in_parent_folders("root.hcl"))}/catalog/modules/apigw-route"
}

inputs = {
  rest_api_id            = dependency.apigw-rest-api.outputs.rest_api_id
  rest_api_execution_arn = dependency.apigw-rest-api.outputs.execution_arn

  # Top-level by default; a nested route overrides parent_id in its own unit.
  parent_id = dependency.apigw-rest-api.outputs.root_resource_id
}
