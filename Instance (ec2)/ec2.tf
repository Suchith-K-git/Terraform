
# ============================================================
# OLD TERRAFORM CONFIGURATION (COMMENTED OUT)
# ============================================================

# resource "aws_key_pair" "my_key" {
#   key_name   = "terraform-key"
#   public_key = file("terraform-key.pub")
# }

# resource "aws_default_vpc" "default" {
#   tags = {
#     Name = "default_vpc"
#   }
# }

# resource "aws_security_group" "my_security_group" {
#   name        = "automate-sg"
#   description = "security group practice"
#   vpc_id      = aws_default_vpc.default.id # interpolation

#   ingress {
#     from_port   = 22
#     to_port     = 22
#     protocol    = "tcp"
#     cidr_blocks = ["0.0.0.0/0"]
#     description = "ssh"
#   }

#   ingress {
#     from_port   = 80
#     to_port     = 80
#     protocol    = "tcp"
#     cidr_blocks = ["0.0.0.0/0"]
#     description = "http"
#   }

#   egress {
#     from_port   = 0
#     to_port     = 0
#     protocol    = "-1"
#     cidr_blocks = ["0.0.0.0/0"]
#     description = "all traffic"
#   }

#   tags = {
#     Name = "automate-sg"
#   }
# }

# resource "aws_instance" "my_instance" {
#   key_name               = aws_key_pair.my_key.key_name
#   vpc_security_group_ids = [aws_security_group.my_security_group.id]
#   instance_type          = var.instance_type
#   ami                    = var.ami_id

#   root_block_device {
#     volume_size = var.volume_size
#     volume_type = var.volume_type

#     tags = {
#       Name = "ebs-volume"
#     }
#   }

#   tags = {
#     Name = "My-Server"
#   }
# }


# ============================================================
# NEW TERRAFORM CONFIGURATION
# ============================================================

# key pair

resource "aws_key_pair" "my_key" {
  key_name   = "terraform-key"
  public_key = file("terraform-key.pub")

  tags = {
    Environment = var.env
  }
}

# default vpc

resource "aws_default_vpc" "default" {
  tags = {
    Name        = "default-vpc"
    Environment = var.env
  }
}

# security groups

resource "aws_security_group" "my_security_group" {
  name        = "harish-sg"
  description = "ssh http https"
  vpc_id      = aws_default_vpc.default.id

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
    description = "ssh enabled"
  }

  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
    description = "http enabled"
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
    description = "all traffic"
  }

  tags = {
    Name        = "${var.env}-harish-sg"
    Environment = var.env
  }
}

# EC2 instances using for_each

resource "aws_instance" "my_instance" {
  for_each = tomap({
    "${var.env}-devops-micro" = "t3.micro"
    "${var.env}-devops-small" = "t3.small"
    "${var.env}-devops-large" = "c7i-flex.large"
  })

  depends_on = [
    aws_security_group.my_security_group,
    aws_key_pair.my_key
  ]

  key_name               = aws_key_pair.my_key.key_name
  instance_type          = each.value
  vpc_security_group_ids = [aws_security_group.my_security_group.id]
  ami                    = var.ec2_ami_id
  user_data              = file("nginxinstallation.sh")

  root_block_device {
    volume_size = var.env == "prod" ? 30 : var.ec2_default_root_storage_size
    volume_type = "gp3"

    tags = {
      Name = "volume"
    }
  }

  tags = {
    Name        = each.key
    Environment = var.env
  }
}
