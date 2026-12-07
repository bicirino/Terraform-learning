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

  // Envia o script para a instância 
  provisioner "file" {
    source      = "web.sh"
    destination = "/tmp/web.sh"

  }

  // Define os parâmetros de ligação que o Terraform utiliza para aceder à máquina remota e executar o provisioner
  connection {
    type        = "ssh"
    user        = var.user
    private_key = file("keypair")
    host        = self.public_ip
  }

  // Executa script web.sh de maneira remota na instância
  provisioner "remote-exec" {

    inline = [
      "chmod +x /tmp/web.sh",
      "sudo /tmp/web.sh"
    ]

  }
}