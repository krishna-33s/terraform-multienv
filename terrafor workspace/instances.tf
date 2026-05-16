resource "aws_instance" "example" {
  ami           = local.ami_id
  instance_type = lookup(var.instance_type,local.env)
  vpc_security_group_ids = [aws_security_group.allow_all.id]

  tags = {
    Name = "${var.project}-${local.env}"
    component = var.project
  }
}

resource "aws_security_group" "allow_all" {
  name        = "allow_all-${local.env}"
  description = "Allow all inbound traffic and all outbound traffic"
  
  egress {
    from_port        = 0
    to_port          = 0
    protocol         = "-1"
    cidr_blocks      = ["0.0.0.0/0"]
   
  }

  ingress {
    from_port        = 0
    to_port          = 0
    protocol         = "-1"
    cidr_blocks      = ["0.0.0.0/0"]
  }


  tags = {
    Name = "allow_all-${local.env}"
  }
}