data "aws_caller_identity" "current" {}

data "aws_region" "current" {}

data "aws_ecr_image" "aria" {
  repository_name = aws_ecr_repository.aria.name
  image_tag       = "latest"
}