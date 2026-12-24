data "aws_caller_identity" "current" {}

data "aws_region" "current" {}

data "aws_iam_policy_document" "trust" {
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

data "aws_iam_policy_document" "api_invoke" {
  count = length(var.api_gateway_targets) > 0 ? 1 : 0

  statement {
    sid     = "InvokeApiGatewayTargets"
    effect  = "Allow"
    actions = ["execute-api:Invoke"]
    resources = [
      for target in values(var.api_gateway_targets) :
      "arn:aws:execute-api:${data.aws_region.current.region}:${data.aws_caller_identity.current.account_id}:${target.rest_api_id}/${target.stage}/*/*"
    ]
  }
}
