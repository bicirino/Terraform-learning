variable "nome_usuario" { 
    description = "Nome do usuário"
    type = string
}

variable "ambiente" { 
    description = "Ambiente de execução" 
    type = string 


    validation { 
        condition = contains(["dev" , "staging", "prod"], var.ambiente)
        error_message = "O ambiente deve ser 'dev', 'staging' ou 'prod'."
    }
}

