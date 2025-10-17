provider "aws" {
  region = "us-east-1"
}

# Key Pair for SSH
resource "aws_key_pair" "epicbook_key" {
  key_name   = "epicbook-key-new"
  public_key = file("/Users/molugusirisha/.ssh/id_rsa_aws.pub")
}

# Security Group
resource "aws_security_group" "web_sg" {
  name        = "epicbook-sg"
  description = "Allow SSH & HTTP"

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

# Fetch the latest Amazon Linux 2023 AMI
data "aws_ami" "amazon_linux_2023" {
  most_recent = true
  owners      = ["amazon"]

  filter {
    name   = "name"
    values = ["al2023-ami-*-x86_64"]
  }

  filter {
    name   = "architecture"
    values = ["x86_64"]
  }
}

# EC2 Instance
resource "aws_instance" "web" {
  ami                    = data.aws_ami.amazon_linux_2023.id
  instance_type          = "t3.micro"
  key_name               = aws_key_pair.epicbook_key.key_name
  security_groups         = [aws_security_group.web_sg.name]

  tags = {
    Name = "epicbook-web"
  }
}

# Outputs
output "public_ip" {
  value = aws_instance.web.public_ip
}

output "admin_user" {
  value = "ec2-user"
}
