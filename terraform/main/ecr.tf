resource "aws_ecr_repository" "aria" {
  name                 = "aria-agent"
  image_tag_mutability = "IMMUTABLE"
  force_delete         = false

  image_scanning_configuration {
    scan_on_push = true
  }
}

