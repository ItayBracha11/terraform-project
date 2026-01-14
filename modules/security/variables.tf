
variable "ssh_allowed_cidrs" {
  type        = list(string)
  description = "CIDR blocks allowed to SSH into the instance"
}

variable "aws_vpc_id" {
  type        = string
  description = "VPC ID"
}