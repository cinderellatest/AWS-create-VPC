terraform {
 required_providers {
   aws = {
     source  = "hashicorp/aws"
     version = "6.33.0"
   }
 }
  required_version = ">= 1.14.8"
}

provider "aws" {
  region     = "us-east-1"
  access_key = ""
  secret_key = ""
}