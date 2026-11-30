# "main.tf" serve para definir os recursos que serão provisionados na infraestrutura. Ele utiliza as variáveis definidas em "variables.tf" para parametrizar a criação dos recursos

terraform { 
    
    required_version = ">= 1.5.0" // versão mínima do Terraform necessária para executar o projeto

    required_providers {  // define os provedores necessários para o projeto
        null = {  // provedor "null" é utilizado para criar recursos que não possuem um provedor específico, como recursos de teste ou placeholders
            
            source = "hashicorp/null"  // fonte do provedor | "hashicorp/null" indica que o provedor é mantido pela HashiCorp e é chamado de "null"
            version = "~> 3.2.1" // versão do provedor 
        }
    }
}

provider "null" {} // inicializa o provedor "null" para ser utilizado na criação de recursos 

locals {  // bloco "locals" é utilizado para definir variáveis locais que podem ser utilizadas em todo o projeto. Elas são úteis para armazenar valores derivados de outras variáveis ou para simplificar expressões complexas.

    slug_project = lower(replace(var.project_name, " ", "-"))  // "slug_project" é uma variável local que armazena o nome do projeto em formato "slug" (tudo em minúsculas e com espaços substituídos por hífens). A função "lower" converte a string para minúsculas e a função "replace" substitui os espaços por hífens.
    prefix = "${local.slug_project}-${var.environment}"  // "prefix" é uma variável local que armazena um prefixo para os recursos, composto pelo "slug" do projeto e pelo ambiente de execução. O operador "${}" é utilizado para interpolar variáveis dentro de strings.

    commom_tags = {  // Tags são utilizadas para adicionar metadados aos recursos provisionados. Elas ajudam na organização, identificação e gerenciamento dos recursos na infraestrutura.
        ManagedBy = "Terraform"  // tag "ManagedBy" indica que o recurso é gerenciado pelo Terraform
        Environment = var.environment // tag "Environment" indica o ambiente de execução do recurso
        Metrics = tostring(var.enable_metrics) // tag "Metrics" indica se as métricas de monitoramento estão habilitadas ou não. A função "tostring" converte o valor booleano da variável "enable_metrics" para string.
    }
}

// 
resource "null_resource" "base_service" {

}