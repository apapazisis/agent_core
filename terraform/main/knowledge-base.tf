resource "aws_s3_bucket" "shopsmart_kb" {
  bucket        = "shopsmart-knowledge-base-${data.aws_caller_identity.current.account_id}"
  force_destroy = true
}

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

resource "aws_bedrockagent_knowledge_base" "shopsmart" {
  name     = "shopsmart-kb"
  role_arn = aws_iam_role.shopsmart_kb.arn

  knowledge_base_configuration {
    type = "MANAGED"

    managed_knowledge_base_configuration {
      embedding_model_type = "MANAGED"
    }
  }

  depends_on = [aws_iam_role_policy.shopsmart_kb]
}

resource "aws_bedrockagent_data_source" "shopsmart_docs" {
  name              = "shopsmart-docs"
  knowledge_base_id = aws_bedrockagent_knowledge_base.shopsmart.id

  data_source_configuration {
    type = "MANAGED_KNOWLEDGE_BASE_CONNECTOR"

    managed_knowledge_base_connector_configuration {
      connector_parameters = jsonencode({
        type    = "S3"
        version = "1"
        connectionConfiguration = {
          bucketName           = "shopsmart-knowledge-base-${data.aws_caller_identity.current.account_id}"
          bucketOwnerAccountId = data.aws_caller_identity.current.account_id
        }
        aclEnabled = false
      })

      media_extraction_configuration {
        image_extraction_configuration {
          image_extraction_status = "DISABLED"
        }
      }
    }
  }

  vector_ingestion_configuration {
    parsing_configuration {
      parsing_strategy = "SMART_PARSING"
    }
  }
}
