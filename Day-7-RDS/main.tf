terraform {
  required_version = ">= 1.3.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = ">= 5.0, < 7.0"
    }
  }
}

provider "aws" {
  region = "us-east-1"
}

resource "aws_subnet" "rds_private_2" {
  vpc_id                  = "vpc-0046b4cc44f84898b"
  cidr_block              = "10.0.2.0/24"
  availability_zone       = "us-east-1b"
  map_public_ip_on_launch = false

  tags = {
    Name = "day-7-rds-private-2"
  }
}

resource "aws_db_subnet_group" "day_7" {
  name        = "day-7-rds"
  description = "Subnets for Day 7 RDS"

  subnet_ids = [
    "subnet-0f923838e717144b2",
    aws_subnet.rds_private_2.id
  ]
}

resource "aws_security_group" "day_7" {
  name        = "day-7-rds"
  description = "Private MySQL RDS security group"
  vpc_id      = "vpc-0046b4cc44f84898b"

  tags = {
    Name = "day-7-rds"
  }
}

resource "aws_db_instance" "day_7" {
  identifier        = "day-7-rds"
  engine            = "mysql"
  engine_version    = "8.4"
  instance_class    = "db.t4g.micro"
  allocated_storage = 20
  storage_type      = "gp3"
  storage_encrypted = true

  username                    = "dbadmin"
  manage_master_user_password = true

  db_subnet_group_name   = aws_db_subnet_group.day_7.name
  vpc_security_group_ids = [aws_security_group.day_7.id]

  publicly_accessible     = false
  multi_az                = false
  backup_retention_period = 1
  deletion_protection     = false
  skip_final_snapshot     = true

  tags = {
    Name = "day-7-rds"
  }
}

output "db_endpoint" {
  description = "MySQL RDS endpoint"
  value       = aws_db_instance.day_7.address
}

output "master_secret_arn" {
  description = "RDS managed master password secret ARN"
  value       = aws_db_instance.day_7.master_user_secret[0].secret_arn
}
