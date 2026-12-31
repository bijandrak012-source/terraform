resource "aws_vpc" "BK" {
  cidr_block = var.vpc_public_cidr

  tags = {
    Name = var.vpc_name
  }
}

# 1 public CIDR = primary block above
# 3 private CIDRs = associations below

resource "aws_vpc_ipv4_cidr_block_association" "private_1" {
  vpc_id     = aws_vpc.BK.id
  cidr_block = var.vpc_private_cidr_1
}

resource "aws_vpc_ipv4_cidr_block_association" "private_2" {
  vpc_id     = aws_vpc.BK.id
  cidr_block = var.vpc_private_cidr_2
}

resource "aws_vpc_ipv4_cidr_block_association" "private_3" {
  vpc_id     = aws_vpc.BK.id
  cidr_block = var.vpc_private_cidr_3
}
