#creating ec2 instance

resource "aws_instance" "devops" {
  ami                    = "ami-07860a2d7eb515d9a"
  instance_type          = "t2.micro"
  key_name               = "N.verginia-key"
  subnet_id              = aws_subnet.public-sub.id
  vpc_security_group_ids = ["${aws_security_group.tf-sg.id}"]
  tags = {
    Name = "Linux"
  }
  user_data = file("html.sh")
  associate_public_ip_address = true
}