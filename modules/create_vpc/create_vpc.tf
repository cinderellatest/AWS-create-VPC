resource "aws_vpc" "create_vpc" {
  cidr_block        = var.cidr
  #instance_tenancy = "default"
  region            = var.region

  tags = {
    Name = var.vpc_name
  }
}