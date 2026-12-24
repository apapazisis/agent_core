resource "aws_api_gateway_resource" "this" {
  rest_api_id = var.rest_api_id
  parent_id   = var.parent_id
  path_part   = var.path_part
}

resource "aws_api_gateway_method" "this" {
  rest_api_id        = var.rest_api_id
  resource_id        = aws_api_gateway_resource.this.id
  http_method        = var.http_method
  operation_name     = var.operation_name
  authorization      = var.authorization
  request_parameters = var.request_parameters
}

resource "aws_api_gateway_integration" "this" {
  rest_api_id             = var.rest_api_id
  resource_id             = aws_api_gateway_resource.this.id
  http_method             = aws_api_gateway_method.this.http_method
  type                    = "AWS_PROXY"
  uri                     = var.function_invoke_arn
  integration_http_method = "POST" # Lambda is always invoked with POST
}

resource "aws_api_gateway_method_response" "this" {
  rest_api_id = var.rest_api_id
  resource_id = aws_api_gateway_resource.this.id
  http_method = aws_api_gateway_method.this.http_method
  status_code = "200"
}

resource "aws_lambda_permission" "this" {
  statement_id  = "AllowApiGateway-${var.operation_name}"
  action        = "lambda:InvokeFunction"
  function_name = var.function_name
  principal     = "apigateway.amazonaws.com"
  # Path parameters such as {orderId} become * in the source ARN.
  source_arn = "${var.rest_api_execution_arn}/*/${aws_api_gateway_method.this.http_method}${replace(aws_api_gateway_resource.this.path, "/\\{[^}]+\\}/", "*")}"
}
