resource "aws_instance" "server1" {
  instance_type          = "t3.micro"
  user_data              = file("setup.sh")
  vpc_security_group_ids = [aws_security_group.sg-demo1.id]
  subnet_id              = aws_subnet.private1.id
  availability_zone      = "us-east-1a"
  ami                    = "ami-0b371e9137cb26847"
  tags = {
    name = "web1"
  }
}
resource "aws_instance" "server2" {
  instance_type          = "t3.micro"
  user_data              = file("setup.sh")
  vpc_security_group_ids = [aws_security_group.sg-demo1.id]
  subnet_id              = aws_subnet.private2.id
  availability_zone      = "us-east-1b"
  ami                    = "ami-0b371e9137cb26847"
  tags = {
    name = "web2"
  }
}