provider "aws" {
  region = var.region
}

# VPC
resource "aws_vpc" "this" {
  cidr_block = var.vpc_cidr

  tags = merge(var.tags, {
    Name = "${var.env}-vpc"
  })
}

# Subnet
resource "aws_subnet" "this" {
  vpc_id     = aws_vpc.this.id
  cidr_block = var.subnet_cidr

  tags = merge(var.tags, {
    Name = "${var.env}-subnet"
  })
}

# EC2
resource "aws_instance" "this" {
  ami           = "ami-02b8269d5e85954ef"   # Amazon Linux (change if needed)
  instance_type = var.instance_type
  subnet_id     = aws_subnet.this.id

  tags = merge(var.tags, {
    Name = "${var.env}-server"
  })
}

# S3 Bucket
resource "aws_s3_bucket" "this" {
  bucket = "${var.bucket_name_prefix}-${var.env}"

  tags = merge(var.tags, {
    Name = "${var.env}-bucket"
  })

  # Enable encryption
  server_side_encryption_configuration {
    rule {
      apply_server_side_encryption_by_default {
        sse_algorithm = "AES256"
      }
    }
  }

  # Lifecycle rule to delete objects after 30 days
  lifecycle_rule {
    id      = "auto-delete-old-objects"
    enabled = true

    expiration {
      days = 30
    }

    noncurrent_version_expiration {
      days = 30
    }

    abort_incomplete_multipart_upload_days = 7
  }

}
