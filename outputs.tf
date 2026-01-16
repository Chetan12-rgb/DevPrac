# VPC ID
output "vpc_id" {
  value       = aws_vpc.this.id
  description = "The ID of the VPC"
}

# Subnet ID
output "subnet_id" {
  value       = aws_subnet.this.id
  description = "The ID of the Subnet"
}

# EC2 public IP
output "instance_public_ip" {
  value       = aws_instance.this.public_ip
  description = "Public IP of the EC2 instance"
}

# S3 bucket name
output "s3_bucket_name" {
  value       = aws_s3_bucket.this.bucket
  description = "The name of the S3 bucket"
}
