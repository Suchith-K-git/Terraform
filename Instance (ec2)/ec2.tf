resource aws_key_pair my_key {
    key_name = "terraform-key"
    public_key = file("terraform-key.pub")
}

resource aws_default_vpc default {
    tags = {
        Name = "default_vpc"
    }
}

resource aws_security_group my_security_group {
    name = "automate-sg"
    description = "security group practice"
    vpc_id = aws_default_vpc.default.id #interpolation

    ingress {
        from_port = 22
        to_port = 22
        protocol = "tcp"
        cidr_blocks = ["0.0.0.0/0"]
        description = "ssh"
    }

    ingress {
        from_port = 80
        to_port = 80
        protocol = "tcp"
        cidr_blocks = ["0.0.0.0/0"]
        description = "http"
    }

    egress {
        from_port = 0
        to_port = 0
        protocol = "-1"
        cidr_blocks = ["0.0.0.0/0"]
        description = "all traffic"
    }

    tags = {
        Name = "automate-sg"
    }
}

resource aws_instance my_instance {
    key_name = aws_key_pair.my_key.key_name
    vpc_security_group_ids = [aws_security_group.my_security_group.id]
    instance_type = var.instance_type
    ami = var.ami_id
    root_block_device {
        volume_size = var.volume_size
        volume_type = var.volume_type

        tags = {
            Name = "ebs-volume"
        }
    }
    
    tags = {
        Name = "My-Server"
    }
}  
