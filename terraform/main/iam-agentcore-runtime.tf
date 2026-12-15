resource "aws_iam_service_linked_role" "agentcore_runtime_identity" {
  aws_service_name = "runtime-identity.bedrock-agentcore.amazonaws.com"
}

data "aws_iam_policy_document" "aria_trust" {
  statement {
    effect  = "Allow"
    actions = ["sts:AssumeRole"]

    principals {
      type        = "Service"
      identifiers = ["bedrock-agentcore.amazonaws.com"]
    }
  }
}

resource "aws_iam_role" "aria" {
  name               = "AriaAgentExecutionRole"
  assume_role_policy = data.aws_iam_policy_document.aria_trust.json
}

resource "aws_iam_role_policy_attachment" "aria" {
  for_each = toset([
    "arn:aws:iam::aws:policy/AmazonBedrockFullAccess",
    "arn:aws:iam::aws:policy/BedrockAgentCoreFullAccess",
    "arn:aws:iam::aws:policy/CloudWatchLogsFullAccess",
    "arn:aws:iam::aws:policy/AmazonEC2ContainerRegistryReadOnly",
  ])

  role       = aws_iam_role.aria.name
  policy_arn = each.value
}

data "aws_iam_policy_document" "aria_ssm" {
  statement {
    sid    = "SSMReadAriaConfig"
    effect = "Allow"
    actions = [
      "ssm:GetParametersByPath",
      "ssm:GetParameters",
      "ssm:GetParameter",
    ]
    resources = [
      "arn:aws:ssm:${data.aws_region.current.region}:${data.aws_caller_identity.current.account_id}:parameter/aria",
      "arn:aws:ssm:${data.aws_region.current.region}:${data.aws_caller_identity.current.account_id}:parameter/aria/*",
    ]
  }
}

resource "aws_iam_role_policy" "aria_ssm" {
  name   = "AriaRuntimeConfigAccess"
  role   = aws_iam_role.aria.id
  policy = data.aws_iam_policy_document.aria_ssm.json
}

data "aws_iam_policy_document" "aria_kb" {
  statement {
    sid       = "BedrockKnowledgeBaseRetrieve"
    effect    = "Allow"
    actions   = ["bedrock:Retrieve"]
    resources = [aws_bedrockagent_knowledge_base.shopsmart.arn]
  }
}

resource "aws_iam_role_policy" "aria_kb" {
  name   = "AriaKnowledgeBaseRetrieve"
  role   = aws_iam_role.aria.id
  policy = data.aws_iam_policy_document.aria_kb.json
}

data "aws_iam_policy_document" "aria_gateway" {
  statement {
    sid       = "InvokeShopSmartGateway"
    effect    = "Allow"
    actions   = ["bedrock-agentcore:InvokeGateway"]
    resources = [aws_bedrockagentcore_gateway.shopsmart.gateway_arn]
  }
}

resource "aws_iam_role_policy" "aria_gateway" {
  name   = "AriaGatewayInvoke"
  role   = aws_iam_role.aria.id
  policy = data.aws_iam_policy_document.aria_gateway.json
}