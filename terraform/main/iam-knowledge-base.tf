data "aws_iam_policy_document" "shopsmart_kb_trust" {
  statement {
    actions = ["sts:AssumeRole"]

    principals {
      type        = "Service"
      identifiers = ["bedrock.amazonaws.com"]
    }

    condition {
      test     = "StringEquals"
      variable = "aws:SourceAccount"
      values   = [data.aws_caller_identity.current.account_id]
    }

    condition {
      test     = "ArnLike"
      variable = "aws:SourceArn"
      values   = ["arn:aws:bedrock:${data.aws_region.current.region}:${data.aws_caller_identity.current.account_id}:knowledge-base/*"]
    }
  }
}

resource "aws_iam_role" "shopsmart_kb" {
  name               = "ShopSmartKnowledgeBaseRole"
  assume_role_policy = data.aws_iam_policy_document.shopsmart_kb_trust.json
}

data "aws_iam_policy_document" "shopsmart_kb" {
  statement {
    actions   = ["s3:ListBucket"]
    resources = ["arn:aws:s3:::shopsmart-knowledge-base-${data.aws_caller_identity.current.account_id}"]
  }

  statement {
    actions   = ["s3:GetObject"]
    resources = ["arn:aws:s3:::shopsmart-knowledge-base-${data.aws_caller_identity.current.account_id}/*"]
  }
}

resource "aws_iam_role_policy" "shopsmart_kb" {
  name   = "ShopSmartKnowledgeBaseS3Read"
  role   = aws_iam_role.shopsmart_kb.id
  policy = data.aws_iam_policy_document.shopsmart_kb.json
}