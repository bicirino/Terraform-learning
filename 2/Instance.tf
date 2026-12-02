resource "aws_instance" "web" {
  ami                    = var.ami_id
  instance_type          = "t2.micro"
  key_name               = aws_key_pair.keypair.key_name
  vpc_security_group_ids = [aws_default_security_group.default.id]
  availability_zone      = "us-east-1a"

  tags = {
    Name    = "Terraform-Instance"
    Project = "Terraform"
  }
}