// Arquivo para logar com o keypair criado na AWS 

resource "aws_key_pair" "keypair" { 
    key_name  = "keypair" // nome do keypair 
    public_key = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIEuS14VHm0shm6wn7lZnZv47XUR/oCJ/1aIO3Wx+3cIl user@DESKTOP-CJJT73N" // Public Keypair gerado no terminal  
}
