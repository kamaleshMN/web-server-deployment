# --------------------------------
# Security Group
# --------------------------------

resource "aws_security_group" "web_sg" {

  name = "web-server-sg"

  ingress {

    from_port = 22
    to_port = 22
    protocol = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {

    from_port = 80
    to_port = 80
    protocol = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {

    from_port = 0
    to_port = 0
    protocol = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

# --------------------------------
# EC2 Instance
# --------------------------------

resource "aws_instance" "web_server" {

  ami = "ami-09ed39e30153c3bf9"

  instance_type = var.instance_type

  key_name = var.key_name

  vpc_security_group_ids = [
    aws_security_group.web_sg.id
  ]

  user_data = file("apache.sh")

  tags = {
    Name = "ApacheWebServer"
  }
}
