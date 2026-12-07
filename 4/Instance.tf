resource "aws_instance" "web" {
  ami                    = var.amiID[var.region]
  instance_type          = "t2.micro"
  key_name               = aws_key_pair.keypair.key_name
  vpc_security_group_ids = [aws_default_security_group.default.id]
  availability_zone      = var.zone

  tags = {
    Name    = "Terraform-Instance"
    Project = "Terraform"
  }
}