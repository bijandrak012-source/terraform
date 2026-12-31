resource "aws_vpc" "BK" {
  cidr_block = var.vpc_cidr

  tags = {
    Name = var.vpc_name
  }
}
