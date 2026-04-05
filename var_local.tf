locals {
  create_VPCs = {
    vpc1 = {
      name   = "test-vpc"
      cidr   = "172.16.0.0/24"
      region = "us-east-1"
    }
    vpc2 = {
      name   = "test-vpc2"
      cidr   = "172.17.0.0/24"
      region = "us-east-1"
    }
  }

  create_subnets = {
    subnet1 = {
      name      = "test-subnet-1"
      cidr      = "172.16.0.0/26"
      az        = "us-east-1a"
      vpc_key   = "vpc1"   # reference to VPC
    }

    subnet2 = {
      name      = "test-subnet-2"
      cidr      = "172.16.0.64/26"
      az        = "us-east-1b"
      vpc_key   = "vpc1"
    }

    subnet3 = {
      name      = "test-subnet-1"
      cidr      = "172.17.0.0/26"
      az        = "us-east-1a"
      vpc_key   = "vpc2"   # reference to VPC
    }

    subnet4 = {
      name      = "test-subnet-2"
      cidr      = "172.17.0.64/26"
      az        = "us-east-1b"
      vpc_key   = "vpc2"
    }
  }
}