env           = "prod"
instance_type = "t3.medium"
vpc_cidr       = "10.1.0.0/16"
subnet_cidr    = "10.1.1.0/24"
bucket_name_prefix = "chetan-prod-bucket-sux1245"


tags = {
  Environment = "prod"
  Owner       = "chetan"
  Project     = "terraform-lab"
}
