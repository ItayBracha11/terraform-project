output "web_sg_id" {
  description = "Security group id for web instances"
  value       = aws_security_group.web.id
}

output "alb_security_group_id" {
  description = ""
  value       = aws_security_group.alb_sg.id
}