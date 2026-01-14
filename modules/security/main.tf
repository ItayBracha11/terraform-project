
resource "aws_security_group" "web" {
  name        = "web-sg"
  description = "Web server security group"
  vpc_id      = var.aws_vpc_id

  tags = {
    Name = "web-sg"
  }
}

resource "aws_security_group" "alb_sg" {
  name        = "alb-sg"
  description = "Security group for the Application Load Balancer"
  vpc_id      = var.aws_vpc_id

  tags = {
    Name = "alb-sg"
  }
}