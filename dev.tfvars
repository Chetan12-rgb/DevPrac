env           = "dev"
instance_type = "t2.micro"
vpc_cidr       = "10.0.0.0/16"
subnet_cidr    = "10.0.1.0/24"
bucket_name_prefix = "chetan-dev-bucket-sux1245"


tags = {
  Environment = "dev"
  Owner       = "chetan"
  Project     = "terraform-lab"
}
