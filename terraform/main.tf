terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 4.16"
    }
  }
  required_version = ">= 1.2.0"
}

provider "aws" {
  region = "ap-southeast-2"
}

resource "aws_instance" "app_server" {
  ami                         = "ami-003d61c3af9cb8356"
  instance_type               = "t3.micro"
  key_name                    = "finalproject-key"
  vpc_security_group_ids      = ["sg-0f8e4f1aa6224afdd"]
  associate_public_ip_address = true

  tags = {
    Name = "FinalProject"
  }
}

output "public_ip" {
  value = aws_instance.app_server.public_ip
}
