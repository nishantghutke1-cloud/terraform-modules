#key pair
resource "aws_key_pair" "key_pair" {
  key_name   = "${var.env}-terraform-pub"
  public_key = file("terraform-pub.pub")

  tags = { 
    Environment = var.env
  }
}



#vpc
resource "aws_default_vpc" "my_vpc" {
  tags = {
    Name        = "${var.env}-vpc"
  }
}

#SG 
resource "aws_security_group" "my_security_grp" {
  name   = "${var.env}-automate_sg"
  vpc_id = aws_default_vpc.my_vpc.id

  #inbound
  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
    description = "SSH"
  }
  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
    description = "HTTP"

  }
  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
    description = "All"
  }

  tags = {
    Name        = "${var.env}-security-group"
    Environment = var.env
  }


}

#Ec2
resource "aws_instance" "my_instance" {
  ami             = var.ec2_ami_id
  instance_type   = var.instance_type
  key_name        = aws_key_pair.key_pair.key_name
  security_groups = [aws_security_group.my_security_grp.name]
  count=var.instance_count
  root_block_device {
    volume_size = var.env == "prd" ? 20 : 10
    volume_type = var.volume_type
  }

  tags = {
    Name        = "${var.env}-infra-app-instance"
    Environment = var.env

  }
}







