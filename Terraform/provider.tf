
terraform {
  required_version = ">= 1.5.0"

  backend "s3" {
    bucket       = "terraform-state-fe6f3d9a"
    key          = "04-ec2-s3-website/terraform.tfstate"
    region       = "us-east-1"
    profile      = "terraform-ci"
    encrypt      = true
    use_lockfile = true
  }

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }

    random = {
      source  = "hashicorp/random"
      version = "~> 3.0"
    }
  }
}

provider "aws" {
  region  = "us-east-1"
  profile = "terraform-ci"
}
