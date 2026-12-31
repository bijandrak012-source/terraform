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

# --- VPC CIDRs: 1 public + 3 private ---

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

variable "vpc_private_cidr_3" {
  description = "VPC CIDR 3 for private subnets (max /16)"
  type        = string
  default     = "10.3.0.0/16"
}

variable "availability_zones" {
  description = "AZs for subnets (index 0/1/2 → AZ 1/2/3)"
  type        = list(string)
  default     = ["ap-south-1a", "ap-south-1b", "ap-south-1c"]
}

variable "public_subnet_cidrs" {
  description = "Public subnet CIDRs (inside vpc_public_cidr). Append only to avoid recreating existing subnets."
  type        = list(string)
  default     = ["10.0.0.0/20", "10.0.16.0/20", "10.0.32.0/20"]
}

variable "private_subnet_cidrs" {
  description = "Private subnet CIDRs — each uses a full /16 private VPC CIDR. Append only."
  type        = list(string)
  default     = ["10.1.0.0/16", "10.2.0.0/16", "10.3.0.0/16"]
}

# --- Route tables (destination + target) ---
# AWS route = Destination CIDR + Target (not "source")

variable "public_route_destination" {
  description = "Destination CIDR for the public route table entry"
  type        = string
  default     = "0.0.0.0/0"
}

variable "public_route_target" {
  description = "Target for public route: none or igw"
  type        = string
  default     = "igw"

  validation {
    condition     = contains(["none", "igw"], var.public_route_target)
    error_message = "public_route_target must be none or igw."
  }
}

variable "private_route_destination" {
  description = "Destination CIDR for the private route table entry"
  type        = string
  default     = "0.0.0.0/0"
}

variable "private_route_target" {
  description = "Target for private route: none (local only) or igw"
  type        = string
  default     = "none"

  validation {
    condition     = contains(["none", "igw"], var.private_route_target)
    error_message = "private_route_target must be none or igw."
  }
}
