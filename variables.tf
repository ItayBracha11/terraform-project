variable "aws_region" {
  description = "AWS region for all resources"
  type = string
  default = "us-east-1"
}

variable "vpc_cidr" {
  description = "CIDR block for the VPC"
  type = string
  default = "10.0.0.0/16"
}

variable "public_subnets_cidr" {
  description = "CIDR blocks for the public subnets"
  type    = list(string)
  default = ["10.0.1.0/24", "10.0.2.0/24"]
}

variable "public_subnet_names" {
  description = "Public subnets names"
  type    = list(string)
  default = ["public-subnet-1", "public-subnet-2"]
}

variable "aws_internet_gateway_route_cidr" {
  description = "CIDR block for the Internet gateway"
  type = string
  default = "0.0.0.0/0"
}

variable "ssh_allowed_cidrs" {
  description = "CIDR blocks allowed to SSH into the instance"
  type = list(string)
  default = ["84.229.217.121/32"]
}

variable "key_name" {
  description = "EC2 key pair name for SSH access"
  type = string
  default = "terraform-keys"
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t3.micro"
}