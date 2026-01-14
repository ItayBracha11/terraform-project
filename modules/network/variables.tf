variable "vpc_cidr" {
  description = "CIDR block for the VPC"
  type = string
}

variable "public_subnets_cidr" {
  description = "CIDR blocks for the subnets"
  type = list(string)
}

variable "public_subnet_names" {
  description = "List of subnet names"
  type    = list(string)
}

variable "aws_internet_gateway_route_cidr" {
  description = "CIDR block for the internet gateway"
  type = string
}

variable "alb_security_group_id" {
  description = "alb security group ID"
  type = string
}