terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.17.0"
    }

    random = {
      source  = "hashicorp/random"
      version = "3.7.2"
    }
  }
}

provider "aws" {
  region = "ap-south-1"
}

# Generate random ID to make bucket name unique
resource "random_id" "random_details" {
  byte_length = 8
}

# Create S3 bucket
resource "aws_s3_bucket" "webhost_bucket" {
  bucket = "webhost-bucket-${random_id.random_details.hex}"
}

# Block S3 bucket public access
resource "aws_s3_bucket_public_access_block" "block_public_access" {
  bucket = aws_s3_bucket.webhost_bucket.id

  block_public_acls       = false
  block_public_policy     = false
  ignore_public_acls      = false
  restrict_public_buckets = false
}

# Attach bucket policy to allow public read access
resource "aws_s3_bucket_policy" "public_read" {
  bucket = aws_s3_bucket.webhost_bucket.id
  
  policy = jsonencode({
    Version = "2012-10-17",
    Statement = [
      {
        Sid       = "PublicReadGetObject",
        Effect    = "Allow",
        Principal = "*",
        Action    = "s3:GetObject",
        Resource = "${aws_s3_bucket.webhost_bucket.arn}/*"
      }
    ]
  })
}

# Upload files to S3
resource "aws_s3_object" "index_html" {
  bucket = aws_s3_bucket.webhost_bucket.id
  key    = "index.html"
  source = "index.html"
  content_type = "text/html"
}

resource "aws_s3_object" "styles_css" {
  bucket = aws_s3_bucket.webhost_bucket.id
  key    = "styles.css"
  source = "styles.css"
  content_type = "text/css"
 }

# aws_s3_bucket_website_configuration
resource "aws_s3_bucket_website_configuration" "webhost_hosting" {
  bucket = aws_s3_bucket.webhost_bucket.id

  index_document {
    suffix = "index.html"
  }
}

# 
output "webhost_bucket_url" {
    value = aws_s3_bucket_website_configuration.webhost_hosting.website_endpoint
 }