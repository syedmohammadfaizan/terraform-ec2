provider "aws" {
  region = "us-east-1"
}

# Agar aapne pehle SG create kiya hai toh yeh same resource file me ho sakta hai.
resource "aws_security_group" "my_sg" {
  name        = "my-security-group"
  description = "Allow SSH and HTTP traffic"

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
    description = "Allow SSH"
  }

  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
    description = "Allow HTTP"
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
    description = "Allow all outbound"
  }

  tags = {
    Name = "terraform-sg"
  }
}

# EC2 instance (use latest AMI id here — replace with value from SSM command)
resource "aws_instance" "my_ec2" {
  ami                    = "ami-07860a2d7eb515d9a"  # replace karo
  instance_type          = "t2.micro"
  key_name               = "new-keypair"               # jo aapne create kiya
  vpc_security_group_ids = [aws_security_group.my_sg.id]

  tags = {
    Name = "Terraform-EC2"
  }
}

output "public_ip" {
  value = aws_instance.my_ec2.public_ip
}
