# --- Subnets ---

resource "aws_subnet" "public" {
  count = length(var.public_subnet_cidrs)

  vpc_id                  = aws_vpc.BK.id
  cidr_block              = var.public_subnet_cidrs[count.index]
  availability_zone       = var.availability_zones[count.index]
  map_public_ip_on_launch = true

  tags = {
    Name = "${var.vpc_name}-public-${count.index + 1}"
    Tier = "public"
  }
}

resource "aws_subnet" "private" {
  count = length(var.private_subnet_cidrs)

  vpc_id                  = aws_vpc.BK.id
  cidr_block              = var.private_subnet_cidrs[count.index]
  availability_zone       = var.availability_zones[count.index]
  map_public_ip_on_launch = false

  depends_on = [
    aws_vpc_ipv4_cidr_block_association.private_1,
    aws_vpc_ipv4_cidr_block_association.private_2,
    aws_vpc_ipv4_cidr_block_association.private_3,
  ]

  tags = {
    Name = "${var.vpc_name}-private-${count.index + 1}"
    Tier = "private"
  }
}

# --- Internet Gateway ---

resource "aws_internet_gateway" "BK" {
  vpc_id = aws_vpc.BK.id

  tags = {
    Name = "${var.vpc_name}-igw"
  }
}

# --- Route tables (2) ---

resource "aws_route_table" "public" {
  vpc_id = aws_vpc.BK.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.BK.id
  }

  tags = {
    Name = "${var.vpc_name}-public-rt"
  }
}

resource "aws_route_table" "private" {
  vpc_id = aws_vpc.BK.id

  tags = {
    Name = "${var.vpc_name}-private-rt"
  }
}

# --- Route table associations ---

resource "aws_route_table_association" "public" {
  count = length(var.public_subnet_cidrs)

  subnet_id      = aws_subnet.public[count.index].id
  route_table_id = aws_route_table.public.id
}

resource "aws_route_table_association" "private" {
  count = length(var.private_subnet_cidrs)

  subnet_id      = aws_subnet.private[count.index].id
  route_table_id = aws_route_table.private.id
}
