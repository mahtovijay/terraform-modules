terraform {
  required_providers {
    aws    = { source = "hashicorp/aws" }
    random = { source = "hashicorp/random" }
  }
}

provider "aws" {
  region = "us-east-1"
}

resource "random_id" "suffix" {
  byte_length = 2
}

module "shared_bucket" {
  source      = "git::https://github.com/mahtovijay/terraform-modules.git//modules/s3_bucket?ref=v1.0.0"
  bucket_name = "team-shared-bucket-${random_id.suffix.hex}"
  tags = {
    env   = "dev"
    owner = "you"
  }
}
