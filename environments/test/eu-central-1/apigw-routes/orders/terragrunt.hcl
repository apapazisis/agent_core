# GET /orders?customerId=...
include "root" {
  path = find_in_parent_folders("root.hcl")
}

include "apigw-lambda-route" {
  path = "${dirname(find_in_parent_folders("root.hcl"))}/_envcommon/apigw-lambda-route.hcl"
}

dependency "lambda" {
  config_path = "${get_terragrunt_dir()}/../../lambda/list-orders"

  mock_outputs = {
    function_name       = "mock"
    function_invoke_arn = "arn:aws:apigateway:eu-central-1:lambda:path/2015-03-31/functions/arn:aws:lambda:eu-central-1:000000000000:function:mock/invocations"
  }
  mock_outputs_allowed_terraform_commands = ["init", "validate", "plan"]
}

inputs = {
  path_part      = "orders"
  http_method    = "GET"
  operation_name = "list_orders"

  function_name       = dependency.lambda.outputs.function_name
  function_invoke_arn = dependency.lambda.outputs.function_invoke_arn

  request_parameters = {
    "method.request.querystring.customerId" = true
  }
}
