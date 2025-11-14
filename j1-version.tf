terraform {
  required_version = ">= 1.12.2"
  required_providers {
    aws = {
      source = "hashicorp/aws"
      version = ">= 6.20"
    }
  }

  backend "s3" {
    bucket = "namkj-s3"
    key = "dev/terraform/workshop/step01/terraform.tfstate"
    region = "ap-northeast-2"

    dynamodb_table = "tf-lock"
  }
}