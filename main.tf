terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = "us-east-1"
}

# Intentionally public S3 bucket for testing Prisma Cloud IaC Checks
resource "aws_s3_bucket" "test_public_bucket" {
  bucket = "prisma-cloud-iac-test-bucket-demo-12345"
}

resource "aws_s3_bucket_public_access_block" "test_public_access" {
  bucket = aws_s3_bucket.test_public_bucket.id

  block_public_acls       = false
  block_public_policy     = false
  ignore_public_acls      = false
  restrict_public_buckets = false
}

resource "aws_s3_bucket_acl" "test_bucket_acl" {
  bucket = aws_s3_bucket.test_public_bucket.id
  acl    = "public-read"
}
