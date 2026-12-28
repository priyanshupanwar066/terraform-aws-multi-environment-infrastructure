# Ec2 Name And tag
resource "aws_key_pair" "my-ssh-key" {
  key_name = "${var.env}-infra-app-key"
  public_key = file("terra-key-ec2.pub")

  tags = {
    Environment = var.env
  }
}





# VPC
resource "aws_default_vpc" "default" {
  
}



# Security Groups
resource "aws_security_group" "infra-app-scg" {
  name = "${var.env}-infra-app-scg"
  description = "This Will Add A Tf generated Security Group"
  vpc_id = aws_default_vpc.default.id

  #inbound Rules
  ingress {
    from_port = 22
    to_port = 22
    protocol = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
    description = "SSH Open"
  }

  ingress {
   from_port = 80
   to_port = 80
   protocol = "tcp"
   cidr_blocks = ["0.0.0.0/0"]
   description = "HTTP Open"
  }

  #Outbound Rules

  egress {
    from_port = 0
    to_port = 0
    protocol = "-1"
    cidr_blocks = ["0.0.0.0/0"]
    description = "All Acess Open OutBound"
  }

  tags = {
    Name = "${var.env}-infra-app-scg"
  }
}


# EC2
resource "aws_instance" "infra-app-instance" {
  count = var.instance_count

  depends_on = [aws_security_group.infra-app-scg, aws_key_pair.my-ssh-key]

  key_name               = aws_key_pair.my-ssh-key.key_name
  vpc_security_group_ids = [aws_security_group.infra-app-scg.id]
  instance_type          = var.instance_type
  ami                    = var.ec2_ami

  root_block_device {
    volume_size = var.env == "prd" ? 20 : 10
    volume_type = "gp3"
  }

  tags = {
    Name        = "${var.env}-infra-app"
    Environment = var.env
  }
}