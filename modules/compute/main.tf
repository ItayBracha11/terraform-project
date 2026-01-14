resource "aws_instance" "web" {
  count = length(var.subnet_ids)

  ami                    = data.aws_ami.amazon_linux_2023.id
  instance_type          = var.instance_type
  subnet_id              = var.subnet_ids[count.index]
  vpc_security_group_ids = var.security_group_ids
  key_name               = var.key_name

  user_data = file("${path.module}/user_data.sh")
  associate_public_ip_address = true


  tags = {
    Name = "web-${count.index + 1}"
  }
}

data "aws_ami" "amazon_linux_2023" {
  most_recent = true
  owners      = ["amazon"]

  filter {
    name   = "name"
    values = ["al2023-ami-*-x86_64"]
  }
}

