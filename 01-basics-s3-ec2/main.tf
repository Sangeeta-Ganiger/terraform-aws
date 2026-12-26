# ---------------------------------------------------------------
# Terraform practice project
# ---------------------------------------------------------------

terraform {
  required_version = ">= 1.5.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = ">= 5.0"
    }
  }

 
  # backend "s3" {
  #   bucket       = "your-tfstate-bucket-name"
  #   key          = "practice/terraform.tfstate"
  #   region       = "ap-south-1"
  #   use_lockfile = true    
  #   encrypt      = true
  # }
}

provider "aws" {
  region = var.region
}

data "aws_caller_identity" "current" {}

locals {
  account_id  = data.aws_caller_identity.current.account_id
  name_prefix = "${var.project_name}-${var.environment}"
}

resource "aws_instance" "web" {
  count         = var.server_count
  ami           = var.ami_id 
  instance_type = var.instance_type            

  tags = {
    Name        = "${local.name_prefix}-web-${count.index}"
    Environment = var.environment
  }

  lifecycle {
    prevent_destroy = false
  }
}

resource "aws_s3_bucket" "env_buckets" {
  for_each = toset(var.bucket_names) # ["logs", "backup"]
  bucket   = "${local.name_prefix}-${each.key}-${local.account_id}"

  tags = {
    Purpose = each.key
  }
}

module "app_bucket" {
  source      = "./modules/s3_bucket"
  bucket_name = "${local.name_prefix}-app-${local.account_id}"
  versioning  = true
}

module "assets_bucket" {
  source      = "./modules/s3_bucket"
  bucket_name = "${local.name_prefix}-assets-${local.account_id}"
  versioning  = false
}

resource "aws_s3_object" "readme" {
  bucket       = module.app_bucket.bucket_id
  key          = "hello.txt"
  content      = "Hello from Terraform!"
  content_type = "text/plain"

  depends_on = [module.app_bucket]
}

