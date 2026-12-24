resource "aws_api_gateway_deployment" "this" {
  rest_api_id = var.rest_api_id
  triggers    = { redeployment = sha1(jsonencode(var.redeployment_hashes)) }

  lifecycle {
    create_before_destroy = true
  }
}

resource "aws_api_gateway_stage" "this" {
  rest_api_id   = var.rest_api_id
  deployment_id = aws_api_gateway_deployment.this.id
  stage_name    = var.stage_name
}