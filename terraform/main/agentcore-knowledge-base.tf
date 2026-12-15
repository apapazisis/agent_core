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
        filterConfiguration = {
          maxFileSizeInMegaBytes = "500"
        }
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
