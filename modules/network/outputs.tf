output "public_subnet_ids" {
  description = "Public subnet IDs"
  value = values(aws_subnet.public)[*].id
}

output "aws_vpc_id" {
  description = "VPC id"
  value = aws_vpc.main.id
}

output "target_group_arn" {
  description = "ALB target group ARN"
  value       = aws_lb_target_group.web.arn
}
