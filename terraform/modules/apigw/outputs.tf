output "redeployment_hash" {
  value = sha1(jsonencode([
    aws_api_gateway_resource.this,
    aws_api_gateway_method.this,
    aws_api_gateway_integration.this,
    aws_api_gateway_method_response.this,
  ]))
}

output "resource_id" {
  value = aws_api_gateway_resource.this.id
}