resource "aws_s3_bucket" "shopsmart_kb" {
  bucket        = "shopsmart-knowledge-base-${data.aws_caller_identity.current.account_id}"
  force_destroy = true
}