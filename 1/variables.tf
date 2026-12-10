// "variables.tf" serve para definir as variáveis que serão utilizadas no projeto. As variáveis permitem parametrizar a infraestrutura, tornando-a mais flexível e reutilizável.

# Variável para informações do projeto
variable "project_name" {

  type        = string                                                   // tipo da variável 
  description = "Nome base do projeto usado para compor identificadores" // descrição da variável
  default     = "LabTerraform"                                           // valor padrão da variável

  // Validação da variável 
  validation {
    condition     = length(trimspace(var.project_name)) > 0   // condição para validar a variável | "length" retorna o tamanho da string | "trimspace" remove espaços em branco no início e no final da string
    error_message = "O nome do projeto não pode estar vazio." // mensagem de erro caso a condição não seja atendida
  }
}

// Variável para o ambiente de execução
variable "environment" {

  type        = string
  description = "Ambiente de execução (dev, stagging, prod)"
  default     = "dev"

  validation {
    condition     = contains(["dev", "staging", "prod"], var.environment)         // condição para validar a variável | "contains" verifica se o valor da variável está contido na lista 
    error_message = "O ambiente de execução deve ser 'dev', 'staging' ou 'prod'." // mensagem de erro caso a condição não seja atendida
  }
}

variable "replicas" {

  type        = number
  description = "Número de instâncias a serem criadas"
  default     = 1

  validation {
    condition     = var.replicas > 0                                  // condição para validar a variável 
    error_message = "O número de instâncias deve ser maior que zero." // mensagem de erro caso a condição não seja atendida
  }
}

variable "enable_metrics" {

  type        = bool
  description = "Habilitar métricas de monitoramento"
  default     = true

  validation {
    condition     = var.enable_metrics == true || var.enable_metrics == false   // condição para validar a variável
    error_message = "O valor de 'enable_metrics' deve ser verdadeiro ou falso." // mensagem de erro caso a condição não seja atendida
  }
}