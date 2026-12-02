// Arquivo para criar uma instância EC2 na AWS
resource "aws_instance" "web" { 
    
    ami = data.aws_ami.amiId.id // Usa a função de encontrar o ID feita no arquivo InstanceId.tf para pegar o ID da imagem 
    instance_type = "t2.micro"
    key_name = aws_key_pair.keypair.key_name // Usa o keypair criado no arquivo Keypair.tf para logar na instância
    vpc_security_group_ids = [aws_security_group.security_group_id.id] // Usa o security group criado no arquivo SecurityGroup.tf para permitir tráfego de entrada e saída na instância
    availability_zone = "us-east-1a" // Zona de disponibilidade da instância

    tags = { 
        Name = "Terraform-Instance"
        Project = "Terraform" 
    }

}