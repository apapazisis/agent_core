resource "aws_dynamodb_table" "orders" {
  name         = "shopsmart-orders"
  billing_mode = "PAY_PER_REQUEST"
  hash_key     = "orderId"

  attribute {
    name = "orderId"
    type = "S"
  }
}