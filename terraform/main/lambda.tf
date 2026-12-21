module "list_orders_lambda" {
  source           = "../modules/lambda"
  name             = "list_orders_lambda"
  source_file      = "${path.module}/lambda/list_orders/handler.py"
  output_path      = "${path.root}/.terraform/list_orders_lambda.zip"

  environment_variables = {
    ORDERS_TABLE = "orders"
  }

   policy_statements = [
    {
      actions   = [
        "dynamodb:Query", 
        "dynamodb:Scan"
      ]
      resources = [aws_dynamodb_table.orders.arn]
    }
  ]
}

module "order_lambda" {
  source           = "../modules/lambda"
  name             = "order_lambda"
  source_file      = "${path.module}/lambda/order/handler.py"
  output_path      = "${path.root}/.terraform/order_lambda.zip"

  environment_variables = {
    ORDERS_TABLE = "orders"
  }

   policy_statements = [
    {
      actions   = [
        "dynamodb:GetItem", 
      ]
      resources = [aws_dynamodb_table.orders.arn]
    }
  ]
}
