resource "aws_instance" "lab_server" {
  ami           = "ami-0c94855ba95c71c99"  # this is for us-east-1; update if region differs
  instance_type = "t2.micro"
}
