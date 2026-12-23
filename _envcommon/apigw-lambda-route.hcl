terraform {
  source = "${dirname(find_in_parent_folders("root.hcl"))}/modules/apigw-lambda-route"
}

# Units live in apigw-routes/<route>/, so the REST API is two levels up.
dependency "apigw-rest-api" {
  config_path = "${get_terragrunt_dir()}/../../apigw-rest-api"

  mock_outputs = {
    rest_api_id      = "mock0000"
    root_resource_id = "mockroot"
    execution_arn    = "arn:aws:execute-api:eu-central-1:000000000000:mock0000"
  }
  mock_outputs_allowed_terraform_commands = ["init", "validate", "plan"]
}

inputs = {
  rest_api_id            = dependency.apigw-rest-api.outputs.rest_api_id
  rest_api_execution_arn = dependency.apigw-rest-api.outputs.execution_arn

  # Top-level by default; a nested route overrides parent_id in its own unit.
  parent_id = dependency.apigw-rest-api.outputs.root_resource_id
}
