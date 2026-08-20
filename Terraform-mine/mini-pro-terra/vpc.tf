
#create vpc
resource "aws_vpc" "pro-vpc" {
  cidr_block = "10.0.0.0/16"
  tags = {
    Name = "pro-vpc"
  }
}

#private subnet
resource "aws_subnet" "pro-private-subnet" {
  vpc_id            = aws_vpc.pro-vpc.id
  cidr_block        = "10.0.1.0/24"
  availability_zone = "ap-south-1a"
}

#public subnet
resource "aws_subnet" "pro-public-subnet" {
  vpc_id            = aws_vpc.pro-vpc.id
  cidr_block        = "10.0.2.0/24"
  availability_zone = "ap-south-1a"
}

#internet gateway
resource "aws_internet_gateway" "pro-igw" {
  vpc_id = aws_vpc.pro-vpc.id
  tags = {
    Name = "pro-igw"
  }
}

#routing table
resource "aws_route_table" "pro-public-rt" {
  vpc_id = aws_vpc.pro-vpc.id
  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.pro-igw.id
  }
}

resource "aws_route_table_association" "pro-public-rt-association" {
  subnet_id      = aws_subnet.pro-public-subnet.id
  route_table_id = aws_route_table.pro-public-rt.id
}

