# GET /orders/{orderId}
include "root" {
  path = find_in_parent_folders("root.hcl")
}

include "apigw-lambda-route" {
  path = "${dirname(find_in_parent_folders("root.hcl"))}/_envcommon/apigw-lambda-route.hcl"
}

dependency "parent" {
  config_path = "${get_terragrunt_dir()}/../orders"

  mock_outputs = {
    resource_id = "mockparent"
  }
  mock_outputs_allowed_terraform_commands = ["init", "validate", "plan"]
}

dependency "lambda" {
  config_path = "${get_terragrunt_dir()}/../../lambda/get-order"

  mock_outputs = {
    function_name       = "mock"
    function_invoke_arn = "arn:aws:apigateway:eu-central-1:lambda:path/2015-03-31/functions/arn:aws:lambda:eu-central-1:000000000000:function:mock/invocations"
  }
  mock_outputs_allowed_terraform_commands = ["init", "validate", "plan"]
}

inputs = {
  parent_id      = dependency.parent.outputs.resource_id
  path_part      = "{orderId}"
  http_method    = "GET"
  operation_name = "get_order"

  function_name       = dependency.lambda.outputs.function_name
  function_invoke_arn = dependency.lambda.outputs.function_invoke_arn

  request_parameters = {
    "method.request.path.orderId" = true
  }
}
