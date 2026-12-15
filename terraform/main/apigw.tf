resource "aws_api_gateway_rest_api" "shopsmart" {
  name        = "shopsmart-api"
  description = "REST API in front of the ShopSmart Lambda"

  endpoint_configuration {
    types = ["REGIONAL"]
  }
}

# GET /orders
resource "aws_api_gateway_resource" "orders" {
  rest_api_id = aws_api_gateway_rest_api.shopsmart.id
  parent_id   = aws_api_gateway_rest_api.shopsmart.root_resource_id
  path_part   = "orders"
}

resource "aws_api_gateway_method" "orders_get" {
  rest_api_id    = aws_api_gateway_rest_api.shopsmart.id
  resource_id    = aws_api_gateway_resource.orders.id
  http_method    = "GET"
  operation_name = "list_orders"
  authorization  = "AWS_IAM"

  # Declared so the gateway exposes it to the LLM as a tool parameter.
  request_parameters = {
    "method.request.querystring.customerId" = true
  }
}

resource "aws_api_gateway_integration" "orders_get" {
  rest_api_id             = aws_api_gateway_rest_api.shopsmart.id
  resource_id             = aws_api_gateway_resource.orders.id
  http_method             = aws_api_gateway_method.orders_get.http_method
  type                    = "AWS_PROXY"
  uri                     = aws_lambda_function.public.invoke_arn
  integration_http_method = "POST"
}

resource "aws_api_gateway_method_response" "orders_get" {
  rest_api_id = aws_api_gateway_rest_api.shopsmart.id
  resource_id = aws_api_gateway_resource.orders.id
  http_method = aws_api_gateway_method.orders_get.http_method
  status_code = "200"
}

resource "aws_lambda_permission" "apigw" {
  statement_id  = "AllowShopSmartApi"
  action        = "lambda:InvokeFunction"
  function_name = aws_lambda_function.public.function_name
  principal     = "apigateway.amazonaws.com"
  source_arn    = "${aws_api_gateway_rest_api.shopsmart.execution_arn}/*/GET/orders"
}
# GET /orders

resource "aws_api_gateway_deployment" "shopsmart" {
  rest_api_id = aws_api_gateway_rest_api.shopsmart.id

  triggers = {
    redeployment = sha1(jsonencode([
      aws_api_gateway_resource.orders,
      aws_api_gateway_method.orders_get,
      aws_api_gateway_integration.orders_get,
      aws_api_gateway_method_response.orders_get,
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
