output "instance_ids" {
  description = "EC2 instance IDs"
  value       = aws_instance.web[*].id
}

