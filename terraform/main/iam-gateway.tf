data "aws_iam_policy_document" "shopsmart_gateway_trust" {
  statement {
    sid     = "GatewayAssumeRolePolicy"
    effect  = "Allow"
    actions = ["sts:AssumeRole"]

    principals {
      type        = "Service"
      identifiers = ["bedrock-agentcore.amazonaws.com"]
    }
  }
}

resource "aws_iam_role" "shopsmart_gateway" {
  name               = "ShopSmartGatewayRole"
  assume_role_policy = data.aws_iam_policy_document.shopsmart_gateway_trust.json
}

data "aws_iam_policy_document" "shopsmart_gateway" {
  statement {
    effect    = "Allow"
    actions   = ["execute-api:Invoke"]
    resources = ["${aws_api_gateway_stage.this.execution_arn}/GET/orders"]
  }
}

resource "aws_iam_role_policy" "shopsmart_gateway" {
  name   = "ShopSmartApiInvoke"
  role   = aws_iam_role.shopsmart_gateway.id
  policy = data.aws_iam_policy_document.shopsmart_gateway.json
}
