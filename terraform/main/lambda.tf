resource "aws_cloudwatch_log_group" "public_lambda" {
  name              = "/aws/lambda/${local.public_lambda_name}"
  retention_in_days = 14
}

data "archive_file" "public_lambda" {
  type        = "zip"
  source_file = "${path.module}/lambda/handler.py"
  output_path = "${path.root}/.terraform/public_lambda.zip"
}

resource "aws_lambda_function" "public" {
  function_name    = local.public_lambda_name
  role             = aws_iam_role.public_lambda.arn
  runtime          = "python3.13"
  architectures    = ["arm64"]
  handler          = "handler.lambda_handler"
  filename         = data.archive_file.public_lambda.output_path
  source_code_hash = data.archive_file.public_lambda.output_base64sha256
  memory_size      = 128
  timeout          = 10

  depends_on = [
    aws_cloudwatch_log_group.public_lambda,
    aws_iam_role_policy_attachment.public_lambda_logs,
  ]
}
