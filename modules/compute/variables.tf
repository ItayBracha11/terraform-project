variable "key_name" {
  type        = string
  description = "EC2 key pair name for SSH access"
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
}

variable "subnet_ids" {
  description = "List of subnet IDs (one per AZ)"
  type        = list(string)
}

variable "security_group_ids" {
  description = "Security groups attached to the instance"
  type        = list(string)
}