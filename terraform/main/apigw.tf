resource "aws_api_gateway_rest_api" "shopsmart" {
  name        = "shopsmart-api"
  description = "REST API in front of the ShopSmart Lambda"

  endpoint_configuration {
    types = ["REGIONAL"]
  }
}

module "list_orders_gateway" {
  source                 = "../modules/apigw"
  rest_api_id            = aws_api_gateway_rest_api.shopsmart.id
  rest_api_execution_arn = aws_api_gateway_rest_api.shopsmart.execution_arn
  parent_id              = aws_api_gateway_rest_api.shopsmart.root_resource_id
  function_name          = module.list_orders_lambda.function_name
  function_invoke_arn    = module.list_orders_lambda.function_invoke_arn
  path_part              = "orders"
  http_method            = "GET"
  operation_name         = "list_orders"

  request_parameters = {
    "method.request.querystring.customerId" = true
  }
}

module "order_gateway" {
  source                 = "../modules/apigw"
  rest_api_id            = aws_api_gateway_rest_api.shopsmart.id
  rest_api_execution_arn = aws_api_gateway_rest_api.shopsmart.execution_arn
  parent_id              = module.list_orders_gateway.resource_id
  function_name          = module.order_lambda.function_name
  function_invoke_arn    = module.order_lambda.function_invoke_arn
  path_part              = "{orderId}"
  http_method            = "GET"
  operation_name         = "get_order"

  request_parameters = {
    "method.request.path.orderId" = true
  }
}

resource "aws_api_gateway_deployment" "shopsmart" {
  rest_api_id = aws_api_gateway_rest_api.shopsmart.id

  triggers = {
    redeployment = sha1(jsonencode([
      module.list_orders_gateway.redeployment_hash,
      module.order_gateway.redeployment_hash,
    ]))
  }

  lifecycle {
    create_before_destroy = true
  }
}

resource "aws_api_gateway_stage" "this" {
  rest_api_id   = aws_api_gateway_rest_api.shopsmart.id
  deployment_id = aws_api_gateway_deployment.shopsmart.id
  stage_name    = var.environment
}
