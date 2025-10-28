resource "aws_vpc" "vpc" {

  cidr_block = "10.10.0.0/16"

}

resource "aws_subnet" "public-sub" {

  cidr_block        = "10.10.1.0/24"
  availability_zone = "us-east-1a"
  vpc_id            = aws_vpc.vpc.id

}

resource "aws_subnet" "pvt-sub" {

  cidr_block        = "10.10.2.0/24"
  availability_zone = "us-east-1b"
  vpc_id            = aws_vpc.vpc.id

}

resource "aws_internet_gateway" "igw" {

  vpc_id = aws_vpc.vpc.id

}

resource "aws_route_table" "pub-rt" {

  vpc_id = aws_vpc.vpc.id
  route {

    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.igw.id

  }

}
resource "aws_route_table" "pvt-rt" {

  vpc_id = aws_vpc.vpc.id


}


resource "aws_route_table_association" "s2" {
  route_table_id = aws_route_table.pub-rt.id
  subnet_id      = aws_subnet.public-sub.id
}