
# 1. Creation of VPC
resource "aws_vpc" "dev" {
  cidr_block = "10.0.0.0/16"

  tags = {
    Name = "dev"
  }
}

# 2. Creation of Public Subnet
resource "aws_subnet" "dev-pub-1" {
  vpc_id            = aws_vpc.dev.id
  cidr_block        = "10.0.0.0/24"
  availability_zone = "us-east-1a"
  tags = {
    Name = "dev-sub-pub-1"
  }
}

# 3. Creation of Private Subnet
resource "aws_subnet" "dev-pvt-2" {
  vpc_id            = aws_vpc.dev.id
  cidr_block        = "10.0.1.0/24"
  availability_zone = "us-east-1a"

  tags = {
    Name = "dev-subnet-2"
  }
}

# 4. Creation of Internet Gateway
resource "aws_internet_gateway" "dev" {
  vpc_id = aws_vpc.dev.id

  tags = {
    Name = "dev-igw"
  }
}

# 5. Creation of Public Route Table
resource "aws_route_table" "dev" {
  vpc_id = aws_vpc.dev.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.dev.id
  }

  tags = {
    Name = "dev-public-rt"
  }
}

# 6. Route Table Association
resource "aws_route_table_association" "dev" {
  route_table_id = aws_route_table.dev.id
  subnet_id      = aws_subnet.dev-pub-1.id
}

# 7. Creation of Security Group
resource "aws_security_group" "dev" {
  name        = "dev-security-group"
  description = "Allow SSH and HTTP traffic"
  vpc_id      = aws_vpc.dev.id

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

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

  tags = {
    Name = "dev-security-group"
  }
}

# 8. Creation of EC2 Server
resource "aws_instance" "dev" {
  ami                    = "ami-0b371e9137cb26847"
  instance_type          = "t3.micro"
  subnet_id              = aws_subnet.dev-pub-1.id
  vpc_security_group_ids = [aws_security_group.dev.id]

  tags = {
    Name = "dev-server"
  }
}
