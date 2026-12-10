resource "local_file" "boas_vindas" { 
    
    filename = "${path.module}/bem-vindo.txt"
    content = "Bem-vindo ao Terraform! Este arquivo foi gerado via IaaC"
    
}