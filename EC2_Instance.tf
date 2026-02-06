provider "aws" {
  region = "us-east-1"
}

resource "aws_instance" "my_first_ec2" {
  ami           = "ami-0b6c6ebed2801a5cb"
  instance_type = "t2.micro"

  subnet_id              = "subnet-0a95271b0d67604fd"
  vpc_security_group_ids = ["sg-0ccad8b0992af4521"]

  tags = {
    Name = "Simple-EC2"
  }
}

