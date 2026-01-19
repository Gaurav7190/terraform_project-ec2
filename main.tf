provider "aws" {
  region     = var.region
  access_key = var.access_key
  secret_key = var.secret_key
}

resource "aws_security_group" "web-server" {
  name        = "web-server-new"
  description = "Security group for web server"
  vpc_id      = "vpc-0d6ea101717f769a0"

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

resource "aws_instance" "web-server" {
  ami           = "ami-0150ccaf51ab55a51"
  instance_type = "t2.micro"
  key_name      = "key"

  # Reference the security group correctly
  vpc_security_group_ids = [aws_security_group.web-server.id]

  user_data = <<-EOF
              #!/bin/bash
              sudo su
              yum update -y
              yum install httpd -y
              systemctl start httpd
              systemctl enable httpd
              echo "<html><h1> Welcome to CETPA </h1></html>" > /var/www/html/index.html
              EOF

  tags = {
    Name = "web_instance"
  }
}
