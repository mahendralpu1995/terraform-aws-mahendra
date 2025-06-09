terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "5.94.1"
    }
  }
}

provider "aws" {
  region = "us-east-1"
}

data "aws_ami" "name" {
  most_recent = true
  owners      = ["amazon"]
}


output "aws_ami" {
  value = data.aws_ami.name.id
}

#Security group
data "aws_security_group" "name" {
  tags = {
    Name = "MySG"
    ENV = "PROD"
  }
}

output "security_group" {
  value = data.aws_security_group.name
}

#VPC ID
data "aws_vpc" "name" {
  tags = {
    ENV  = "PROD"
    Name = "my-vpc"
  }
}
output "vpc_id" {
  value = data.aws_vpc.name.id
}

#availibilityZone
data "aws_availability_zones" "name" {
  state = "available"
}

output "aws_zones" {
  value = data.aws_availability_zones.name
}

#Subnet ID
data "aws_subnet" "name" {
  filter {
    name = "vpc-id"
    values = [data.aws_vpc.name.id]
  }
  tags ={
  Name = "private-subnet"
}
}

#To get the account details
data "aws_caller_identity" "name" {
}

data "aws_region" "name" {
  
}
output "caller_info" {
  value = data.aws_caller_identity.name
}

output "region_name" {
  value = data.aws_region.name
}
resource "aws_instance" "myserver" {
  ami           = "ami-0e449927258d45bc4"
  instance_type = "t2.micro"
  subnet_id = data.aws_subnet.name.id
  security_groups = [data.aws_security_group.name.id]

  tags = {
    Name = "SampleServer"
  }
}
