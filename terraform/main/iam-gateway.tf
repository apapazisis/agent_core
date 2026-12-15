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