resource "aws_subnet" "create_vpc_subnets" {
  vpc_id            = var.vpc_id
  cidr_block        = var.cidr
  availability_zone = var.az

  tags = {
    Name = var.name
  }
}