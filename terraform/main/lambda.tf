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
