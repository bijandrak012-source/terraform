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

# --- Route tables: type destination + target manually ---
# AWS console: Destination = CIDR, Target = gateway (there is no "source")
# Target values: "none" | "igw" | "igw-xxxxxxxx" (manual gateway id)

variable "public_route_destination" {
  description = "Manual Destination CIDR for public RT (e.g. 0.0.0.0/0)"
  type        = string
  default     = "0.0.0.0/0"
}

variable "public_route_target" {
  description = "Manual Target for public RT: none | igw | igw-xxxx"
  type        = string
  default     = "igw"
}

variable "private_route_destination" {
  description = "Manual Destination CIDR for private RT (e.g. 0.0.0.0/0)"
  type        = string
  default     = "0.0.0.0/0"
}

variable "private_route_target" {
  description = "Manual Target for private RT: none | igw | igw-xxxx"
  type        = string
  default     = "none"
}
