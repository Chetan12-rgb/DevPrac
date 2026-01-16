variable "env" {
  description = "Environment name (dev/prod)"
  type        = string
}

variable "region" {
  type    = string
  default = "ap-south-1"
}

variable "instance_type" {
  type = string
}

variable "vpc_cidr" {
  type = string
}

variable "subnet_cidr" {
  type = string
}

variable "tags" {
  type = map(string)
}
 
variable "bucket_name_prefix" {
  description = "Prefix for S3 bucket name"
  type        = string
}
