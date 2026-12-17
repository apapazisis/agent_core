data "archive_file" "list_orders_lambda" {
  type        = "zip"
  source_file = "${path.module}/lambda/list_orders/handler.py"
  output_path = "${path.root}/.terraform/list_orders_lambda.zip"
}

module "list_orders_lambda" {
  source           = "../modules/lambda"
  name             = "list_orders_lambda"
  filename         = data.archive_file.list_orders_lambda.output_path
  source_code_hash = data.archive_file.list_orders_lambda.output_base64sha256
}

data "archive_file" "order_lambda" {
  type        = "zip"
  source_file = "${path.module}/lambda/order/handler.py"
  output_path = "${path.root}/.terraform/order_lambda.zip"
}

module "order_lambda" {
  source           = "../modules/lambda"
  name             = "order_lambda"
  filename         = data.archive_file.order_lambda.output_path
  source_code_hash = data.archive_file.order_lambda.output_base64sha256

  environment_variables = {
    ORDERS_TABLE = "orders"
  }

   policy_statements = [
    {
      actions   = [
        "dynamodb:GetItem", 
        "dynamodb:PutItem", 
        "dynamodb:UpdateItem", 
        "dynamodb:Query", 
        "dynamodb:Scan"
      ]
      resources = [aws_dynamodb_table.orders.arn]
    }
  ]
}