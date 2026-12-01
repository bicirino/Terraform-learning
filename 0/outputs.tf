// "outputs.tf" serve para definir as saídas do projeto, que são valores que podem ser acessados após a execução do Terraform

output "service_prefix" { 
    
    // value é o valor da saída, que neste caso, é a variável local "prefix" definida no arquivo "main.tf". Ela armazena o prefixo para os recursos, composto pelo "slug" do projeto e pelo ambiente de execução.     
    value = local.prefix 

    // descrição da saída
    description = "Prefixo padronizado gerado a partir de locals"
}

output "worker_names" { 

    // value é o valor da saída, que neste caso, é uma lista de nomes de workers gerados a partir do recurso "null_resource".
    value = [for node in null_resource.worker_node : node.triggers.node_name]

    // descrição da saída
    description = "Lista de nome dos workers gerados a partir do recurso null_resource"
}