// Arquivo responsável por definir as variáveis que serão utilizadas no projeto


variable "region" {
  default = "us-east-1"
}

variable "zone" {
  default = "us-east-1a"
}

variable "ami_id" {
  description = "AMI disponibilizada pelo LocalStack"
  type        = string
  default     = "ami-024f768332f0"
}

variable "web_port" {
  description = "Porta local usada para acessar o site no container"
  type        = number
  default     = 8080
}