# Knowledge base

resource "aws_s3_bucket" "knowledge_base" {
  bucket = "shopsmart-knowledge-base-${data.aws_caller_identity.current.account_id}"
}

