data "aws_iam_policy_document" "public_lambda_trust" {
  statement {
    effect  = "Allow"
    actions = ["sts:AssumeRole"]

    principals {
      type        = "Service"
      identifiers = ["lambda.amazonaws.com"]
    }
  }
}

resource "aws_iam_role" "public_lambda" {
  name               = "ShopSmartPublicLambdaRole"
  assume_role_policy = data.aws_iam_policy_document.public_lambda_trust.json
}

resource "aws_iam_role_policy_attachment" "public_lambda_logs" {
  role       = aws_iam_role.public_lambda.name
  policy_arn = "arn:aws:iam::aws:policy/service-role/AWSLambdaBasicExecutionRole"
}