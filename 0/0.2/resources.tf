resource "local_file" "boas_vindas" { 
    
    filename = "${path.module}/bem-vindo.txt"
    content  = "Bem-vindo ao Terraform, ${var.nome_usuario}! Ambiente atual: ${var.ambiente}."
    
}