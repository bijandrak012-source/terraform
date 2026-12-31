variable "aws_region" {
  description = "AWS region for the provider"
  type        = string
  default     = "ap-south-1"
}

variable "vpc_name" {
  description = "Name tag for the VPC"
  type        = string
  default     = "BK"
}

# --- 3 VPC CIDRs: 1 public + 2 private ---

variable "vpc_public_cidr" {
  description = "VPC CIDR for public subnets (primary, max /16)"
  type        = string
  default     = "10.0.0.0/16"
}

variable "vpc_private_cidr_1" {
  description = "VPC CIDR 1 for private subnets (max /16)"
  type        = string
  default     = "10.1.0.0/16"
}

variable "vpc_private_cidr_2" {
  description = "VPC CIDR 2 for private subnets (max /16)"
  type        = string
  default     = "10.2.0.0/16"
}

variable "availability_zones" {
  description = "Two AZs for public/private subnet pairs"
  type        = list(string)
  default     = ["ap-south-1a", "ap-south-1b"]
}

variable "public_subnet_cidrs" {
  description = "2 public subnet CIDRs (inside vpc_public_cidr)"
  type        = list(string)
  default     = ["10.0.0.0/20", "10.0.16.0/20"]
}

variable "private_subnet_cidrs" {
  description = "2 private subnet CIDRs — each uses the full /16 private VPC CIDR"
  type        = list(string)
  default     = ["10.1.0.0/16", "10.2.0.0/16"]
}
