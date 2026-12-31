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

# --- Route tables (2) — routes managed separately so WF can update them ---

resource "aws_route_table" "public" {
  vpc_id = aws_vpc.BK.id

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

locals {
  # Manual target → gateway id. "none" = no route. "igw" = this stack's IGW. else use typed id.
  public_route_enabled  = lower(trimspace(var.public_route_target)) != "none" && trimspace(var.public_route_destination) != ""
  private_route_enabled = lower(trimspace(var.private_route_target)) != "none" && trimspace(var.private_route_destination) != ""

  public_gateway_id = (
    lower(trimspace(var.public_route_target)) == "igw" ? aws_internet_gateway.BK.id : trimspace(var.public_route_target)
  )
  private_gateway_id = (
    lower(trimspace(var.private_route_target)) == "igw" ? aws_internet_gateway.BK.id : trimspace(var.private_route_target)
  )
}

resource "aws_route" "public" {
  count = local.public_route_enabled ? 1 : 0

  route_table_id         = aws_route_table.public.id
  destination_cidr_block = trimspace(var.public_route_destination)
  gateway_id             = local.public_gateway_id
}

resource "aws_route" "private" {
  count = local.private_route_enabled ? 1 : 0

  route_table_id         = aws_route_table.private.id
  destination_cidr_block = trimspace(var.private_route_destination)
  gateway_id             = local.private_gateway_id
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
