terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
    archive = {
      source  = "hashicorp/archive"
      version = "~> 2.0"
    }
  }
}

terraform {
  backend "s3" {
    bucket       = "apapazisis-test-terraform-state"
    key          = "agent-core.tfstate"
    region       = "eu-central-1"
    use_lockfile = true
  }
}

module "main" {
  source = "../../main"

  environment = "test"
  image_tag   = "latest"
}
