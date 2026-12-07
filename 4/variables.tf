// Arquivo responsável por definir as variáveis que serão utilizadas no projeto


variable "region" {
  default = "us-east-1"
}

variable "zone" {
  default = "us-east-1a"
}
variable "user" {
  default = "ubuntu"
}

variable "amiID" {
  type = map(any)
  default = {
    "us-east-1" = "ami-0c55b159cbfafe1f0"
    "us-east-2" = "ami-0b59bfac6be064b78"
    "us-west-1" = "ami-0bdb828fd58c52235"
    "us-west-2" = "ami-0915e09cc7ceee3ab"
  }
}