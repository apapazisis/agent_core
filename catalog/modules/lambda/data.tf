data "archive_file" "order_lambda" {
  type        = "zip"
  source_file = var.source_file
  output_path = var.output_path
}
