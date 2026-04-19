
resource "aws_vpc" "net" {
  cidr_block       = "10.0.0.0/16"
  instance_tenancy = "default"

  tags = {
    Name = "terra-vpc"
  }
}

resource "aws_subnet" "sub"{
    vpc_id = aws_vpc.net.id
    cidr_block = "10.0.0.0/24"
    availability_zone = "ap-south-1b"
    tags = {
        name = "terra-sub"
    }
    
}

resource "aws_internet_gateway" "igw"{
    vpc_id = aws_vpc.net.id
    tags = {
         name = "terra-igw"
    }
}

resource "aws_route_table" "table"{
    vpc_id = aws_vpc.net.id
    tags = {
        name = "terra-table"
    }
}

resource "aws_route_table_association" "sub-add" {
    subnet_id = aws_subnet.sub.id
    route_table_id = aws_route_table.table.id
}

resource"aws_route" "terra-route"{
    route_table_id = aws_route_table.table.id
    destination_cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.igw.id
}