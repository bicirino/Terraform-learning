// para obter qualquer informação que esteja fora do Terraform, usamos fontes de dados (data)
data "aws_ami" "amiId" {

    // filtro para pegar a imagem mais recente 
    most_recent = true 

    // filtro para pegar o nome da imagem que queremos, nesse caso, será a ubuntu 22.04 
    filter {
        name = "name"
        values = ["ubuntu/images/hvm-ssd/ubuntu-jammy-22.04-amd64-server-*"]
    }

    // filtro para pegar o tipo de virtualização da imagem | "hvm" significa "hardware virtual machine" - é o tipo de virtualização mais comum para instâncias EC2
    filter { 
        name = "virtualization-type"
        values = ["hvm"]
    }

    // filtro para pegar o proprietário da imagem
    owners = ["099720109477"] // ID da Amazon

}