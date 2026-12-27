terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.75.0"
    }
  }
}

provider "aws" {
  region = var.region
  s3_use_path_style = true
}

resource "aws_s3_bucket" "main" {
  bucket = "${var.bucket}-${var.Environment}"

  tags = {
    Name        = "${var.bucket}-${var.Environment}"
    Environment = var.Environment
     }
}

terraform {
  backend "s3" {
    
  }
}
#ignore 2